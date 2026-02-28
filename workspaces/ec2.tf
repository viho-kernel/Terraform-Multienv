resource "aws_instance" "example" {
  count = length(var.name)
  ami = local.ami_id
  vpc_security_group_ids = [aws_security_group.security-group1.id]

  instance_type = lookup(var.instance_type, local.environment)
  tags = {
    Name = "${var.name[count.index]}-${local.environment}"
    Project = var.project
    Envrionment = local.environment
  }

}

resource "aws_security_group" "security-group1" {
  name        = "allow_tls-${local.environment}"
  description = "Allow TLS inbound traffic and all outbound traffic for ${local.environment}"

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  ingress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }
  
  tags = {
    Name = "Terraform-securtiy-group"
  }
}