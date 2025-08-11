resource "aws_launch_template" "lt" {
  name_prefix   = "terraform-lt"
  image_id      = data.aws_ami.bastion_ubuntu.id
  instance_type = "t3.micro"
  key_name      = aws_key_pair.ssh_keypair.id

  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [aws_security_group.ec2_sg.id]

  }

  user_data = base64encode(<<-EOF
        #!/bin/bash
        apt update -y
        apt install -y nginx
        systemctl start nginx
        systemctl enable nginx
        echo "Hello from $(hostname)" > /usr/share/nginx/html/index.html
        EOF
  )

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "terraform-ec2-lab"
    }
  }
}