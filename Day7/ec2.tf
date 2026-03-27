## key-pair
resource "aws_key_pair" "ec2_key_pair" {
  key_name = "terra-key-ec2"
  public_key = file("terra-key-ec2.pub")
}
## vpc
resource "aws_default_vpc" "default" {
 
}
## security group 
resource "aws_security_group" "my_security_group" {
  name        = "security_group_sg"
  description = "This will add a security group"
  vpc_id      = aws_default_vpc.default.id



        ingress {
            from_port = 22
            to_port = 22
            protocol = "tcp"
            cidr_blocks = ["0.0.0.0/0"]
            description = "ssh-open"
        }

        ingress {
            from_port = 80
            to_port = 80
            protocol = "tcp"
            cidr_blocks = ["0.0.0.0/0"]
            description = "http-open"
        }

         egress {
            from_port = 0
            to_port = 0
            protocol = "-1"
            cidr_blocks = ["0.0.0.0/0"]
            description = "All access open outbounds"
        }

        tags = {
            name = "security_group_sg"
        }
}


## ec2
resource "aws_instance" "my_ec2" {
  count = 2 
  key_name = aws_key_pair.ec2_key_pair.key_name
  security_groups =  [aws_security_group.my_security_group.name]
  ami           = var.ec2_ami
  ## always remember mention the ami id only in your region which you mentioned during "aws configure"
  instance_type = var.ec2_instance_type
  

  root_block_device {
    volume_size = 15
    volume_type = "gp3"

  }

  tags = {
    Name = "my-ec2-dev"
    Enviornment = var.env
  }
}