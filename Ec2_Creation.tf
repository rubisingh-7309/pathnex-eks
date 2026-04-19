provider "aws" {
  region = "eu-north-1"
}

resource "aws_instance" "myec2" {
  ami           = "ami-0a0823e4ea064404d"
  instance_type = "t3.micro"
  count         =  1
  key_name      = "keypair"
  subnet_id     = "subnet-08b718a4083cb6fa5"
  vpc_security_group_ids = ["sg-0a01aab279b87e765"]

  tags = {
    Name = "MyEC2"
  }
}
output "public_ip" {
  value = aws_instance.myec2[0].public_ip
}