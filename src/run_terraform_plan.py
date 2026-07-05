# src/run_terraform_plan.py
import subprocess
import os
import json

def run_terraform_plan(terraform_dir, as_json=False):
    """Runs 'terraform plan' in a specified directory and returns the output."""
    if not os.path.exists(terraform_dir):
        raise FileNotFoundError(f"The directory '{terraform_dir}' does not exist.")

    cmd = ["terraform", "plan", "-no-color"]
    if as_json:
        cmd.append("-json")

    try:
        result = subprocess.run(
            cmd,
            cwd=terraform_dir,
            capture_output=True,
            text=True,
            check=True
        )
        
        if as_json:
            return [json.loads(line) for line in result.stdout.strip().split('\n') if line]
        return result.stdout

    except subprocess.CalledProcessError as e:
        print(f"Error running 'terraform plan' (Exit code: {e.returncode})")
        print(f"STDERR:\n{e.stderr}")
        raise e