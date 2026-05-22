#region
provider "aws" {
  region = "ap-south-1"
}

#keyvaluepair

resource "aws_key_pair" "my_key_pair" {
  key_name   = "terra-key-pair"
  public_key = file("terrakey.pub")
}


#VPC

resource "aws_default_vpc" "default" {
}



#Security Group

resource "aws_security_group" "my_security" {
  name   = "terra-security-group"
  vpc_id = aws_default_vpc.default.id #interpolation

}


#inbound &outbound port rules

resource "aws_vpc_security_group_ingress_rule" "allow_http" {
  security_group_id = aws_security_group.my_security.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

# if you want ssh add ingress with port 22

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic" {
  security_group_id = aws_security_group.my_security.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}



#ec2 instance

resource "aws_instance" "my_instance" {
  ami                    = "ami-07a00cf47dbbc844c"
  instance_type          = "t3.micro"
  key_name               = aws_key_pair.my_key_pair.key_name
  vpc_security_group_ids = [aws_security_group.my_security.id]
  root_block_device {
    volume_size = 10
    volume_type = "gp3"
  }
  tags = {
    Name = "terra-automate-server"
  }


}

ubuntu@ip-172-31-36-74:~/terraform_practice$ vim ec2.tf
ubuntu@ip-172-31-36-74:~/terraform_practice$ cat ec2.tf
#region
provider "aws" {
  region = "ap-south-1"
}

#keyvaluepair

resource "aws_key_pair" "my_key_pair" {
  key_name   = "terra-key-pair"
  public_key = file("terrakey.pub")
}


#VPC

resource "aws_default_vpc" "default" {
}



#Security Group

resource "aws_security_group" "my_security" {
  name   = "terra-security-group"
  vpc_id = aws_default_vpc.default.id #interpolation

}


#inbound &outbound port rules

resource "aws_vpc_security_group_ingress_rule" "allow_http" {
  security_group_id = aws_security_group.my_security.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

# if you want ssh add ingress with port 22

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic" {
  security_group_id = aws_security_group.my_security.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}



#ec2 instance

resource "aws_instance" "my_instance" {
  count = 1
  ami                    = "ami-07a00cf47dbbc844c"
  instance_type          = "t3.micro"
  key_name               = aws_key_pair.my_key_pair.key_name
  vpc_security_group_ids = [aws_security_group.my_security.id]
  root_block_device {
    volume_size = 10
    volume_type = "gp3"
  }
  tags = {
    Name = "terra-automate-server"
  }


}
