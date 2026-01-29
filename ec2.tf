resource "aws_launch_template" "web" {
  name_prefix   = "web-template"
  image_id      = "ami-03f4878755434977f" # Amazon Linux 2 (Mumbai)
  instance_type = var.instance_type

  user_data = base64encode(<<EOF
#!/bin/bash
yum install httpd -y
systemctl start httpd
echo "Hello from Terraform AWS Project" > /var/www/html/index.html
EOF
  )

  vpc_security_group_ids = [aws_security_group.ec2_sg.id]
}
