import os
import re

DOMAINS = ["network", "compute", "data", "security", "management", "integration"]

# Regex to replace remote state lookups with direct resource references
remote_state_pattern = re.compile(r'"\$\{data\.terraform_remote_state\.[a-z0-9_]+\.outputs\.(aws_[a-z0-9_]+)_(tfer--[a-zA-Z0-9_-]+)_id\}"')

def clean_file(filepath):
    with open(filepath, 'r') as f:
        lines = f.readlines()
        
    new_lines = []
    changed = False
    
    for line in lines:
        # Remove invalid terraformer default exports
        if 'ipv6_netmask_length' in line and '"0"' in line:
            changed = True
            continue
        if 'multivalue_answer_routing_policy' in line and '"false"' in line:
            changed = True
            continue
        if 'enable_lni_at_device_index' in line and '"0"' in line:
            changed = True
            continue
        if 'map_customer_owned_ip_on_launch' in line and '"false"' in line:
            changed = True
            continue
        if 'private_ip_list' in line:
            changed = True
            continue
        if 'private_ips_count' in line and '"0"' in line:
            changed = True
            continue
        if 'interface_type' in line and ('"interface"' in line or '"vpc_endpoint"' in line):
            changed = True
            continue
            
        # Replace terraform_remote_state outputs with direct resource references
        new_line, num_subs = remote_state_pattern.subn(r'\1.\2.id', line)
        if num_subs > 0:
            changed = True
        
        new_lines.append(new_line)
        
    if changed:
        with open(filepath, 'w') as f:
            f.writelines(new_lines)
        print(f"Cleaned {filepath}")

for domain in DOMAINS:
    if os.path.exists(domain):
        for root, dirs, files in os.walk(domain):
            for file in files:
                if file.endswith(".tf"):
                    clean_file(os.path.join(root, file))

print("Cleanup completed.")
