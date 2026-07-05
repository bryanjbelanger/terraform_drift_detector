data "terraform_remote_state" "vpc" {
  backend = "local"
  config = {
    path = "${path.module}/aws/vpc/terraform.tfstate"
  }
}

data "terraform_remote_state" "subnet" {
  backend = "local"
  config = {
    path = "${path.module}/aws/subnet/terraform.tfstate"
  }
}

data "terraform_remote_state" "route_table" {
  backend = "local"
  config = {
    path = "${path.module}/aws/route_table/terraform.tfstate"
  }
}

output "vpc_ids" {
  value = data.terraform_remote_state.vpc.outputs
}

output "subnet_ids" {
  value = data.terraform_remote_state.subnet.outputs
}

output "route_table_ids" {
  value = data.terraform_remote_state.route_table.outputs
}
