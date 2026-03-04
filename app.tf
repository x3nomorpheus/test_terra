resource "aws_security_group" "ec2_sg" {
  name        = "ec2-sg"
  description = "Allow 8080 from ALB"
  vpc_id      = aws_vpc.main.id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-ec2-sg"
  }
}

resource "aws_security_group_rule" "ec2_from_alb_8080" {
  type                     = "ingress"
  from_port                = 8080
  to_port                  = 8080
  protocol                 = "tcp"
  security_group_id        = aws_security_group.ec2_sg.id
  source_security_group_id = aws_security_group.alb_sg.id
  description              = "Allow 8080 from ALB"
}

resource "aws_instance" "app" {
  ami                         = data.aws_ami.amazon-linux.id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.public.id
  vpc_security_group_ids      = [aws_security_group.ec2_sg.id]
  associate_public_ip_address = true

  key_name = "${var.project_name}-key"

  user_data = <<-EOF
    #!/bin/bash
    set -eux

    dnf update -y
    dnf install -y docker

    systemctl enable docker --now

    docker pull ${var.app_image}

    docker run -d --name go-rest-api -p ${var.app_port}:${var.app_port} ${var.app_image}
  EOF

  tags = {
    Name = "${var.project_name}-ec2"
  }
}

