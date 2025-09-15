#!/bin/bash
yum update -y

# Install Apache, PHP, and MySQL client
amazon-linux-extras enable php7.4
yum install -y httpd php php-mysqlnd wget unzip

# Start Apache
systemctl start httpd
systemctl enable httpd

# Download and configure WordPress
wget https://wordpress.org/latest.tar.gz
tar -xzf latest.tar.gz
rsync -av wordpress/* /var/www/html/

# Set permissions
chown -R apache:apache /var/www/html/
chmod -R 755 /var/www/html/
# Configure WordPress to use private DB
cd /var/www/html
cp wp-config-sample.php wp-config.php
sed -i "s/database_name_here/${db_name}/" wp-config.php
sed -i "s/username_here/${db_user}/" wp-config.php
sed -i "s/password_here/${db_password}/" wp-config.php
sed -i "s/localhost/${db_private_ip}/" wp-config.php

# Restart Apache
systemctl restart httpd
