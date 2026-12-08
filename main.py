import argparse
import os
import subprocess
from pathlib import Path

from dotenv import load_dotenv
from langchain_core.prompts import ChatPromptTemplate, MessagesPlaceholder
from langchain_core.tools import tool

# LangChain imports
from langchain_openai import ChatOpenAI
from langgraph.graph import START, MessagesState, StateGraph
from langgraph.prebuilt import ToolNode, tools_condition
from pydantic import SecretStr

# Load environment variables (e.g., LM_STUDIO_BASE_URL, LM_STUDIO_MODEL)
load_dotenv()

# LM Studio server configuration.
# LM Studio exposes an OpenAI-compatible API, so we point ChatOpenAI's
# base_url at it and use a dummy API key (LM Studio does not require auth
# by default, but the OpenAI client requires a non-empty key to be set).
LM_STUDIO_BASE_URL = os.environ.get(
    "LM_STUDIO_BASE_URL", "http://100.108.155.113:1234/v1"
)
LM_STUDIO_MODEL = os.environ.get("LM_STUDIO_MODEL", "qwen2.5.1-coder-7b-instruct")
LM_STUDIO_API_KEY = os.environ.get("LM_STUDIO_API_KEY", "lm-studio")


def get_llm(temperature: float = 0):
    """
    Build a ChatOpenAI client configured to talk to the local LM Studio server
    instead of the public OpenAI API.
    """
    return ChatOpenAI(
        model=LM_STUDIO_MODEL,
        base_url=LM_STUDIO_BASE_URL,
        api_key=SecretStr(LM_STUDIO_API_KEY),
        temperature=temperature,
    )


llm = get_llm()

# prompt = ChatPromptTemplate.from_messages([
#     ("ai", "So you said you were researching ocean mammals?"),
#     ("human", "Yes, that's right."),
#     ("ai", "Great, what would you like to learn about."),
#     ("human", "{question}")
# ])


def read_file_contents(file_path: str) -> str:
    """Read a Terraform state or plan file and return its contents for prompt injection."""
    import json

    path = Path(file_path)
    if not path.exists():
        raise FileNotFoundError(f"File '{file_path}' does not exist.")

    try:
        content = path.read_text(encoding="utf-8")
    except UnicodeDecodeError:
        content = path.read_text(encoding="utf-8", errors="replace")

    # Aggressively shrink JSON/tfstate files to save tokens and fit inside 8k context windows
    if file_path.endswith(".tfstate") or file_path.endswith(".json"):
        try:
            parsed = json.loads(content)

            # Keep only the essential managed resource attributes for the LLM to analyze
            if "resources" in parsed:
                shrunk_resources = []
                for res in parsed["resources"]:
                    # Skip data sources (read-only) to save massive amounts of tokens
                    if res.get("mode") == "data":
                        continue

                    shrunk_res = {
                        "type": res.get("type"),
                        "name": res.get("name"),
                        "instances": [],
                    }
                    for inst in res.get("instances", []):
                        shrunk_inst = {}
                        if "attributes" in inst:
                            shrunk_inst["attributes"] = inst["attributes"]
                        shrunk_res["instances"].append(shrunk_inst)
                    shrunk_resources.append(shrunk_res)

                parsed = {"resources": shrunk_resources}

            return json.dumps(parsed, separators=(",", ":"))
        except json.JSONDecodeError:
            pass

    return content


# --- Define Tools ---


@tool
def list_terraform_files(directory: str = "terraform") -> str:
    """Lists all .tf files in the given directory."""
    import glob

    path = os.path.join(directory, "**/*.tf")
    files = glob.glob(path, recursive=True)
    return "\n".join(files)


@tool
def read_terraform_file(filepath: str) -> str:
    """Reads the content of a Terraform file."""
    try:
        with open(filepath, "r") as f:
            return f.read()
    except Exception as e:
        return f"Error reading file: {e}"


@tool
def write_terraform_file(filepath: str, content: str) -> str:
    """Writes content to a Terraform file. Overwrites the file if it exists."""
    try:
        with open(filepath, "w") as f:
            f.write(content)
        return f"Successfully wrote to {filepath}"
    except Exception as e:
        return f"Error writing file: {e}"


@tool
def run_terraform_validate(directory: str = "terraform") -> str:
    """Runs terraform validate in the given directory and returns the output."""
    try:
        result = subprocess.run(
            ["terraform", "validate"],
            cwd=directory,
            capture_output=True,
            text=True,
            check=True,
        )
        return result.stdout
    except subprocess.CalledProcessError as e:
        return f"Error:\n{e.stderr}\nOutput:\n{e.stdout}"


@tool
def run_terraform_plan(directory: str = "terraform") -> str:
    """Runs terraform plan in the given directory and returns the output."""
    try:
        result = subprocess.run(
            ["terraform", "plan", "-no-color"],
            cwd=directory,
            capture_output=True,
            text=True,
            check=True,
        )
        return result.stdout
    except subprocess.CalledProcessError as e:
        return f"Error:\n{e.stderr}\nOutput:\n{e.stdout}"


tools = [
    list_terraform_files,
    read_terraform_file,
    write_terraform_file,
    run_terraform_validate,
    run_terraform_plan,
]
llm_with_tools = llm.bind_tools(tools)

# --- Graph Nodes ---

# Global flag for audit mode
AUDIT_ONLY = False


def agent(state: MessagesState):
    """The main agent node that decides whether to use tools or answer."""
    if AUDIT_ONLY:
        system_prompt = (
            "You are a senior Terraform architect with over 15 years of experience. "
            "Your goal is to review the provided Terraform state/plan file and simply list any potential security risks. "
            "Do NOT attempt to use tools or write any code. Just provide a clear, concise audit report."
        )
        # Bind the LLM without tools in audit mode
        chain_llm = llm
    else:
        system_prompt = (
            "You are an autonomous Terraform remediation agent with over 15 years of experience. "
            "Your goal is to review a Terraform state/plan file for security risks, and then FIX those risks "
            "by modifying the actual .tf source code using the provided tools. "
            "After modifying the files, you MUST run terraform validate to ensure syntax is correct, "
            "and then run terraform plan to confirm the changes will apply cleanly. "
            "Only stop when the plan executes successfully with no errors."
        )
        chain_llm = llm_with_tools

    prompt = ChatPromptTemplate.from_messages(
        [("system", system_prompt), MessagesPlaceholder(variable_name="messages")]
    )

    chain = prompt | chain_llm
    response = chain.invoke({"messages": state["messages"]})
    return {"messages": [response]}


def build_graph():
    """Build and compile the LangGraph StateGraph with a ToolNode."""
    builder = StateGraph(MessagesState)
    builder.add_node("agent", agent)
    builder.add_node("tools", ToolNode(tools))

    builder.add_edge(START, "agent")
    builder.add_conditional_edges("agent", tools_condition)
    builder.add_edge("tools", "agent")

    return builder.compile()


# Main execution
if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Terraform Drift Detector")
    parser.add_argument(
        "--audit-only",
        action="store_true",
        help="Only list security concerns without making any changes.",
    )
    args = parser.parse_args()

    if args.audit_only:
        AUDIT_ONLY = True
        print("Running in AUDIT ONLY mode. The agent will not modify files.")

    graph = build_graph()
    print("Graph Architecture (ASCII):")
    print(graph.get_graph().draw_ascii())

    # 1. Update the terraform state
    print("Updating Terraform state...")
    try:
        subprocess.run(
            ["terraform", "apply", "-refresh-only", "-auto-approve"],
            cwd="terraform",
            check=True,
            capture_output=True,
        )
    except subprocess.CalledProcessError:
        print(
            "Warning: Failed to refresh state. Proceeding with existing state if available."
        )

    # 2. Read the actual state file
    state_file = "terraform/terraform.tfstate"
    if not os.path.exists(state_file) and os.path.exists("terraform.tfstate"):
        state_file = "terraform.tfstate"

    print(f"Reading state file: {state_file}")
    file_contents = read_file_contents(state_file)

    # 2. Initialize the graph state
    if AUDIT_ONLY:
        user_prompt = f"Here is the current Terraform state file showing the deployed infrastructure:\n\n```json\n{file_contents}\n```\n\nPlease list any security risks you find. Do not make any changes."
    else:
        user_prompt = f"Here is the current Terraform state file showing the deployed infrastructure:\n\n```json\n{file_contents}\n```\n\n1. Identify security risks in this state.\n2. Use the `list_terraform_files` tool to find the source code.\n3. Read the files, then use the `write_terraform_file` tool to apply fixes.\n4. Run `run_terraform_validate` and `run_terraform_plan` until successful."

    initial_state = {"messages": [("user", user_prompt)]}

    print("Invoking agent graph (this may take a while)...")

    # 3. Run the graph
    for event in graph.stream(initial_state):
        for node, state in event.items():
            print(f"\n--- Output from {node} ---")
            last_message = state["messages"][-1]
            if hasattr(last_message, "tool_calls") and last_message.tool_calls:
                print(
                    f"Tool Calls Requested: {[t['name'] for t in last_message.tool_calls]}"
                )
            elif hasattr(last_message, "content") and last_message.content:
                print(
                    last_message.content[:500] + "..."
                    if len(last_message.content) > 500
                    else last_message.content
                )
