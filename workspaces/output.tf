output "ami_id" {
    value = data.aws_ami.joindevops.id
  
}

output "ami_attribute" {
    value = data.aws_ami.joindevops
  
}

