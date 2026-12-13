import os
import shutil 
from python_modules.main_modules import terraform_destroy


terraform_directory = "aws_ec2"
terraform_destroy(terraform_directory)
print("-----Terraform destroy completed")

ssh_keys_directory = "aws_ec2/.ssh_keys"
if os.path.isdir(ssh_keys_directory):
    shutil.rmtree(ssh_keys_directory)
    print(f"-----Removed SSH keys")

terraform_output_file = "server_outputs.json"
if os.path.exists(terraform_output_file):
    os.remove(terraform_output_file)
    print(f'-----Removed Terraform output file "{terraform_output_file}"')

print("DONE!")