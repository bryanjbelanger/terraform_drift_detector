import argparse
import os
import sys
from pathlib import Path
from dotenv import load_dotenv
from pydantic import SecretStr

# LangChain imports
from langchain_openai import ChatOpenAI

from langchain_core.prompts import ChatPromptTemplate
from langchain_core.output_parsers import StrOutputParser

from src.run_terraform_plan import run_terraform_plan

# Load environment variables (e.g., LM_STUDIO_BASE_URL, LM_STUDIO_MODEL)
load_dotenv()

# LM Studio server configuration.
# LM Studio exposes an OpenAI-compatible API, so we point ChatOpenAI's
# base_url at it and use a dummy API key (LM Studio does not require auth
# by default, but the OpenAI client requires a non-empty key to be set).
LM_STUDIO_BASE_URL = os.environ.get("LM_STUDIO_BASE_URL", "http://100.108.155.113:1234/v1")
LM_STUDIO_MODEL = os.environ.get("LM_STUDIO_MODEL", "qwen_qwen3.5-4b")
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



def read_file_contents(file_path: str) -> str:
    """Read a Terraform state or plan file and return its contents for prompt injection."""
    path = Path(file_path)
    if not path.exists():
        raise FileNotFoundError(f"File '{file_path}' does not exist.")

    try:
        return path.read_text(encoding="utf-8")
    except UnicodeDecodeError:
        return path.read_text(encoding="utf-8", errors="replace")


def analyze_drift(state_file_path: str):
    """
    Analyze a Terraform state or plan file using LangChain, powered by a
    local LM Studio model.
    """
    print(f"Analyzing drift for: {state_file_path}")
    print(f"Using LM Studio model '{LM_STUDIO_MODEL}' at {LM_STUDIO_BASE_URL}")

    file_contents = read_file_contents(state_file_path)

    # 1. Initialize the LLM (pointed at LM Studio)
    llm = get_llm()

    # 2. Create a Prompt Template
    prompt = ChatPromptTemplate.from_messages([
        ("system", "You are an expert AWS Cloud Architect and Terraform specialist. Analyze the provided Terraform plan/state and describe any drift or security concerns."),
        ("user", "Here is the Terraform file path: {file_path}\n\nFile contents:\n```\n{file_contents}\n```\n\nWhat can you tell me about it?")
    ])

    # 3. Create the Chain
    chain = prompt | llm | StrOutputParser()

    # 4. Invoke the Chain
    try:
        print("Invoking LangChain agent...")
        response = chain.invoke({"file_path": state_file_path, "file_contents": file_contents})
        print("\n--- Agent Response ---\n")
        print(response)
    except Exception as e:
        print(f"Error during LLM invocation: {e}", file=sys.stderr)



def main():
    parser = argparse.ArgumentParser(description="Terraform Drift Detector AI Agent")
    parser.add_argument(
        "--file",
        type=str,
        required=False,
        default="./terraform/terraform.tfstate",
        help="Path to the terraform.tfstate or plan JSON file to analyze."
    )

    args = parser.parse_args()

    # Define the relative or absolute path to where your Terraform files live
    # (e.g., if you have a 'terraform/' folder in your root)
    tf_directory = "./terraform"

    print(f"Starting Terraform plan for: {tf_directory}\n")

    try:
        # Call the function from the src directory
        plan_output = run_terraform_plan(tf_directory, as_json=False)

        print("--- Terraform Plan Output Successfully Captured ---")
        print(plan_output)

    except Exception as e:
        print(f"Execution failed: {e}")

    state_file_path = args.file
    if not os.path.exists(state_file_path):
        print(f"Error: File '{state_file_path}' does not exist.", file=sys.stderr)
        sys.exit(1)
    analyze_drift(state_file_path)

if __name__ == "__main__":
    main()
