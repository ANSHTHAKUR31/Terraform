variable "ec2_instance_type" {
  default = "t2.micro"
  type = string
}
variable "ec2_root_storage_size" {
  default = 15
  type = number
}
variable "ec2_ami" {
  default = "ami-07062e2a343acc423"
  type = string
}
variable "env"{
  default = "production"
  type = string
}