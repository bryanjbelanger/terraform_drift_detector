import os
import shutil
import subprocess

DOMAIN_MAPPING = {
    "network": ["vpc", "subnet", "route_table", "igw", "nat", "vpn_connection", "vpn_gateway", "customer_gateway", "transit_gateway", "eip", "eni", "route53", "api_gateway", "api_gatewayv2", "cloudfront", "vpc_endpoint", "vpc_peering", "alb", "elb"],
    "compute": ["ec2_instance", "auto_scaling", "eks", "ecs", "elastic_beanstalk", "lambda", "batch", "emr", "codedeploy"],
    "data": ["rds", "dynamodb", "s3", "elasticache", "redshift", "efs", "ebs", "docdb", "qldb", "msk", "glue", "datapipeline"],
    "security": ["iam", "kms", "sg", "nacl", "waf", "waf_regional", "wafv2_regional", "secretsmanager", "securityhub", "cloudtrail", "acm", "accessanalyzer", "cognito", "identitystore", "ecr", "ecrpublic"],
    "management": ["cloudwatch", "logs", "config", "ssm", "cloudformation", "budgets", "opsworks", "resourcegroups", "servicecatalog", "cloudhsm", "devicefarm", "workspaces", "organization", "xray", "codebuild", "codecommit", "codepipeline"],
    "integration": ["sns", "sqs", "sfn", "mq", "swf", "appsync", "iot", "media_package", "media_store", "medialive", "firehose", "kinesis", "es"]
}

def get_domain(service):
    for domain, services in DOMAIN_MAPPING.items():
        if service in services:
            return domain
    return "other"

root_dir = "/Users/bryanbelanger/Projects/terraform_drift_detector"
generated_dir = os.path.join(root_dir, "generated", "aws")

if not os.path.exists(generated_dir):
    print("generated directory not found!")
    exit(1)

services = [d for d in os.listdir(generated_dir) if os.path.isdir(os.path.join(generated_dir, d))]

for service in services:
    domain = get_domain(service)
    domain_dir = os.path.join(root_dir, domain)
    service_dir = os.path.join(generated_dir, service)
    
    os.makedirs(domain_dir, exist_ok=True)
    
    # Copy root config files if not exist
    for root_file in ["providers.tf", "variables.tf"]:
        src = os.path.join(root_dir, root_file)
        dst = os.path.join(domain_dir, root_file)
        if not os.path.exists(dst) and os.path.exists(src):
            shutil.copy2(src, dst)
            
    # Move tf files
    for f in os.listdir(service_dir):
        if not f.endswith(".tf"):
            continue
        if f in ["provider.tf", "variables.tf"]:
            continue
            
        src_file = os.path.join(service_dir, f)
        if f == "outputs.tf":
            dst_file = os.path.join(domain_dir, f"outputs_{service}.tf")
        else:
            dst_file = os.path.join(domain_dir, f)
            # Avoid overwriting if same name exists
            if os.path.exists(dst_file):
                dst_file = os.path.join(domain_dir, f"{service}_{f}")
        shutil.copy2(src_file, dst_file)
        
    # Migrate state
    state_file = os.path.join(service_dir, "terraform.tfstate")
    if os.path.exists(state_file):
        out_state_file = os.path.join(domain_dir, "terraform.tfstate")
        
        # List resources
        res = subprocess.run(["terraform", "state", "list", f"-state={state_file}"], capture_output=True, text=True)
        if res.returncode == 0:
            for resource in res.stdout.splitlines():
                if resource.strip():
                    print(f"Moving {resource} from {service} to {domain}")
                    subprocess.run(["terraform", "state", "mv", f"-state={state_file}", f"-state-out={out_state_file}", resource, resource], capture_output=True)

print("Migration completed.")
