resource "aws_instance" "appserver" {
  ami=var.myami
  instance_type=var.ins-type
  key_name=var.mykey
  subnet_id=var.app-sub-id
  vpc_security_group_ids=var.app-sg-id
  tags={
    Name="appserver"
  }
} 
