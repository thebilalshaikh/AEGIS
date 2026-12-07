data "aws_ssm_parameter" "al2023" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

resource "aws_launch_template" "app" {
  name          = "aegis-app"
  image_id      = data.aws_ssm_parameter.al2023.value
  instance_type = "t3.micro"
  user_data     = base64encode(replace(file("${path.module}/bootstrap.sh"), "\r\n", "\n"))

  network_interfaces {
    device_index                = 0
    associate_public_ip_address = false
    security_groups             = [aws_security_group.app.id]
  }

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  tags = {
    Name    = "aegis-app"
    Project = "AEGIS"
  }

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name    = "aegis-app"
      Project = "AEGIS"
    }
  }
}