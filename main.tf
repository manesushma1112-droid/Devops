resource "aws_instance" "tf-EC2" {
      ami =  var.ami_id
     instance_type = var.instance_type
      key_name = var.key_name
     subnet_id = var.subnet_id
    security_groups = ["sg-02a3815cf15047420"]

  user_data = <<-EOT
    #!/bin/bash
    apt update -y
    apt install -y nginx
    systemctl start nginx
    systemctl enable nginx
    # We even use the Terraform variable inside the server!
    echo "<h1>Hello from Terraform Locals Demo  environment)</h1>" > /var/www/html/index.html
EOT

  tags = {
    Name = var.instance_name
  }
}
  
