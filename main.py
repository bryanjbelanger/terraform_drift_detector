import re
import os
from pathlib import Path

# LangChain imports
from langchain_openai import ChatOpenAI

from langchain_core.prompts import ChatPromptTemplate, MessagesPlaceholder
from langchain_core.output_parsers import StrOutputParser

from langgraph.graph import StateGraph, START, END
from langchain_core.tools import tool
from pydantic import SecretStr
from dotenv import load_dotenv

from langgraph.graph import MessagesState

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


def analyze_terraform(state: MessagesState):
    """Node that analyzes the Terraform contents provided in the messages."""
    # We bind a system prompt to the LLM for this node
    prompt = ChatPromptTemplate.from_messages([
        ("system", "You are a senior Terraform architect with over 15 years of experience. You are to review the provided Terraform plan/state file and identify any potential security risks."),
        MessagesPlaceholder(variable_name="messages")
    ])
    
    # Create the LCEL chain for this node
    chain = prompt | llm
    
    # Invoke the chain using the current state's messages
    response = chain.invoke({"messages": state["messages"]})
    
    # Return the AI response to be appended to the state
    return {"messages": [response]}


def build_graph():
    """Build and compile the LangGraph StateGraph."""
    builder = StateGraph(MessagesState)
    builder.add_node("analyze_terraform", analyze_terraform)
    builder.add_edge(START, "analyze_terraform")
    builder.add_edge("analyze_terraform", END)
    return builder.compile()

# Main execution
if __name__ == "__main__":
    graph = build_graph()
    
    from IPython.display import Image, display
    display(Image(graph.get_graph().draw_mermaid_png()))

    # 1. Read the actual state file
    state_file = "terraform/terraform.tfstate"
    print(f"Reading state file: {state_file}")
    file_contents = read_file_contents(state_file)
    
    # 2. Initialize the graph state with a Human message containing the file contents
    initial_state = {
        "messages": [
            ("user", f"Please review this Terraform state file for security risks:\n\n```json\n{file_contents}\n```")
        ]
    }

    print("Invoking graph...")
    # 3. Run the graph
    result = graph.invoke(initial_state)

    print("\n--- Agent Response ---\n")
    # 4. Print the content of the final message (the AI's response)
    print(result["messages"][-1].content)
