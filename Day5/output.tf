#  output "ec2_public_ip" {
#   value = aws_instance.my_ec2[*].public_ip
#  }

# output "ec2_public_dns" {
#  value = aws_instance.my_ec2[*].public_dns
# }
output "ec2_public_ip" { # foreach meta arguments
  value = [
    for key in aws_instance.my_ec2:key.public_ip
  ]
}
output "ec2_public_dns" { # foreach meta arguments
  value = [
    for key in aws_instance.my_ec2:key.public_dns
  ]
}
# here key can be anything is is use to access like in loops like i,j,k 
