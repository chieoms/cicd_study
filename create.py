from json import load

from python.main_modules import (
    terraform_init,
    terraform_apply,
    terraform_outputs,
    generate_ssh_keys,
    run_ansible_playbook,
    generate_ansible_inventory,
)

terraform_directory = "aws"
ansible_directory = "ansible"

# generate_ssh_keys("server_key", terraform_directory)
# terraform_init(terraform_directory)
terraform_apply(terraform_directory)
terraform_outputs(terraform_directory, "server", ".")


with open("config.json", "r") as var_file:
    config = load(var_file)
s3_bucket_name = config["existing_s3_bucket_name"]
aws_region = config["aws_region"]

with open("server_outputs.json", "r") as var_file:
    server_outputs = load(var_file)
instance_id = server_outputs["instance_id"]["value"]

generate_ansible_inventory(
    instance_id, aws_region, s3_bucket_name, "ansible/inventory", "aws_ec2.ini"
)
run_ansible_playbook(ansible_directory, "playbooks/ec2_setup.yml")
