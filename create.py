from python_modules.main_modules import (
    terraform_init,
    terraform_apply,
    terraform_outputs,
    generate_ssh_keys,
)

terraform_directory = "aws"

generate_ssh_keys("server_key", terraform_directory)
# terraform_init(terraform_directory)
# terraform_apply(terraform_directory)
# terraform_outputs(terraform_directory, "server", ".")
