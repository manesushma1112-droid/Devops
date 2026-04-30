resource "aws_security_group" "tf-securitygroup" {
    name = "tf-securitygroup"
    description = "this first security group using tf"
    vpc_id = "vpc-09f7f8b466be1cc54"
    
  tags = {
    Name = "tf-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_tls_ipv4" {
    security_group_id = aws_security_group.tf-securitygroup.id
    description = "this for the https rule"
    cidr_ipv4 = "172.31.0.0/16"
    ip_protocol = "tcp"
    from_port = "443"
    to_port = "443"


    tags = {
        Name = "allow-https"
    }
  
}
