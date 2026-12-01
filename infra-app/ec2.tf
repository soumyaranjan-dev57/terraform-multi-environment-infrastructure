# key pair make and login
resource "aws_key_pair" "my_key" {
  key_name   = "${var.env}-infra-app-key"
  public_key = file("${path.module}/terra-key-ec2.pub")
  tags = { 
    Environment = var.env
  }
}
# VPC  and security groups
data "aws_vpc" "default" {
  default = true
}

resource "aws_security_group" "my_security_group" {
  name   = "${var.env}-infra-app-sg"
  description = "this will add a TF generated security group"
  vpc_id = data.aws_vpc.default.id # interpolation

  # inbound rules
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "SSH open"
  }
    # HTTP access
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "HTTP access"
  }

  # outbound rules
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "all access"
  }
  tags = {
    Environment = "${var.env}-infra-app-sg"
  }
}

# EC2 Instance
resource "aws_instance" "my_terra-module-instance" {
  count = var.instance_count
  depends_on = [
    aws_security_group.my_security_group, aws_key_pair.my_key
  ]

  ami                    = var.ec2_ami_id # ubuntu
  instance_type          = var.instance_type
  key_name               = aws_key_pair.my_key.key_name
  vpc_security_group_ids = [aws_security_group.my_security_group.id]

  


  root_block_device {
      volume_size = var.env == "prd" ? 15 : 10
      volume_type = "gp3"
  }
  tags = {
    Name = "${var.env}-infra-app-instance"
    Environment = var.env
  }

}
