terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}

# Get latest Ubuntu 24.04 AMI via SSM (same as CloudFormation)
data "aws_ssm_parameter" "ubuntu_ami" {
  name = "/aws/service/canonical/ubuntu/server/24.04/stable/current/amd64/hvm/ebs-gp3/ami-id"
}

resource "aws_security_group" "wordpress" {
  name        = "wordpress-sg"
  description = "Allow HTTP, HTTPS, SSH"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "WordPress-SG"
  }
}

resource "aws_instance" "wordpress" {
  ami                    = data.aws_ssm_parameter.ubuntu_ami.value
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.wordpress.id]

  user_data = <<-EOF
    #!/bin/bash
    apt update -y
    apt install -y apache2 mysql-server php php-mysql libapache2-mod-php php-cli php-curl php-xml php-gd php-mbstring wget unzip

    systemctl enable apache2
    systemctl start apache2

    mysql -e 'CREATE DATABASE wordpress;'
    mysql -e 'CREATE USER "wpuser"@"localhost" IDENTIFIED BY "Password123!";'
    mysql -e 'GRANT ALL PRIVILEGES ON wordpress.* TO "wpuser"@"localhost";'
    mysql -e 'FLUSH PRIVILEGES;'

    cd /tmp
    wget https://wordpress.org/latest.zip
    unzip latest.zip
    rm -rf /var/www/html/*
    mv wordpress/* /var/www/html/

    cp /var/www/html/wp-config-sample.php /var/www/html/wp-config.php
    sed -i 's/database_name_here/wordpress/' /var/www/html/wp-config.php
    sed -i 's/username_here/wpuser/' /var/www/html/wp-config.php
    sed -i 's/password_here/Password123!/' /var/www/html/wp-config.php

    chown -R www-data:www-data /var/www/html
    chmod -R 755 /var/www/html

    systemctl restart apache2

    fallocate -l 2G /swapfile
    chmod 600 /swapfile
    mkswap /swapfile
    swapon /swapfile
    echo "/swapfile swap swap defaults 0 0" >> /etc/fstab
  EOF

  tags = {
    Name = "WordPress-Ubuntu"
  }
}
