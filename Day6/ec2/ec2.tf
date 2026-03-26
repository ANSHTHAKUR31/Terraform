## key-pair
resource "aws_key_pair" "my_key_pair" {
  key_name   = "terra-key"
  public_key = file("terra-key.pub")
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
  ## count = 3
  for_each = tomap({
    my-ec2-IAC-1-micro= "t2.micro"
    my-ec2-IAC-2-micro= "t3.micro"
  })
  # depends on ensure that infra will not create until sg and key pair are created
  depends_on = [ aws_security_group.my_security_group,aws_key_pair.my_key_pair ]
  key_name = aws_key_pair.my_key_pair.key_name
  security_groups =  [aws_security_group.my_security_group.name]
   ## always remember mention the ami id only in your region which you mentioned during "aws configure"
  ami           = var.ec2_ami
  # user_data = file("automate.sh")
  #  instance_type = var.ec2_instance 
  instance_type = each.value # ,  foreach meta arguments

 # root_block_device {
 #   volume_size = var.ec2_root_storage_size
 #   volume_type = "gp3"
 # }
  # Conditional eexpression
  root_block_device {
    volume_size = var.env=="production"?20:var.ec2_root_storage_size
    volume_type = "gp3"

  }

  tags = {
    Name = "Day6-ec2"
  }
}