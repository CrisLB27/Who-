#!/bin/bash
dnf update -y
dnf install telnet
dnf install -y httpd
echo "<h1>Servidor Web 1 - Frontend</h1>" > /var/www/html/index.html
systemctl enable httpd
systemctl start httpd