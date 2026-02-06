resource "aws_security_group" "web-sg" {
  name = web-sg
  description = "to attach with webserver"
  ingress  {
    from_port=22
    to_port=22
    protocol="tcp"
    cidr_blocks=["0.0.0.0/0"]
  }

  ingress  {
    to_port=80
    from_port=80
    protocol="tcp"
    cidr_blocks=["0.0.0.0/0"] 
  }

  egress {
    to_port = 0
    from_port = 0
    protocol = "-1"
    cidr_blocks = "0.0.0.0/0"
  } 
}

#fro app-sg
resource "aws_security_group" "app-sg" {
  name = app-sg
  description = "to attach with appserver"
  ingress  {
    from_port=22
    to_port=22
    protocol="tcp"
    cidr_blocks=[var.vpc_cidr]
  }

  ingress  {
    to_port=80
    from_port=80
    protocol="tcp"
    cidr_blocks=[var.web_cidr] 
  }

  egress {
    to_port = 0
    from_port = 0
    protocol = "-1"
    cidr_blocks = "0.0.0.0/0"
  } 
}

resource "aws_security_group" "db-sg" {
  name = db-sg
  description = "to attach with dbserver"
  ingress  {
    from_port=22
    to_port=22
    protocol="tcp"
    cidr_blocks=[var.vpc_cidr]
  }

  ingress  {
    to_port=80
    from_port=80
    protocol="tcp"
    cidr_blocks=[var.app_cidr] 
  }

  egress {
    to_port = 0
    from_port = 0
    protocol = "-1"
    cidr_blocks = "0.0.0.0/0"
  } 
}