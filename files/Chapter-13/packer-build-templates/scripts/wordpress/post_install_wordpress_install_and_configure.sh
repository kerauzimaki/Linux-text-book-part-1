#!/bin/bash

# Install all the wordpress pre-reqs
# When doing sudo apt install, use the -y option to auto accept the
# installation prompt otherwise your installation will hang forever
# waiting for a Y key to be pressed
sudo apt install -y nginx mariadb-server php-fpm php-cli php-mysql php-curl php-gd php-mbstring php-xml php-zip wget unzip

# Add the additional steps needed to complete lab 12: download and extract the
# WordPress content and move to the correct location for Nginx to server the files
wget https://wordpress.org/latest.zip
unzip latest.zip
sudo mv wordpress/* /var/www/html/
cd /var/www/html
sudo mv wp-config-sample.php wp-config.php
sudo sed -i "s/database_name_here/$WP_DATABASE/g" wp-config.php
sudo sed -i "s/username_here/$WP_DATABASE_USER/g" wp-config.php
sudo sed -i "s/password_here/$WP_DATABASE_PASSWORD/g" wp-config.php
# Enable and Start the required services
sudo systemctl enable nginx
sudo systemctl enable mariadb
sudo systemctl start nginx
sudo systemctl start mariadb

# Modify the templated values in the Wordpress wp-config-sample.php
# Using inline MySQL statements from the textbook section:  Inline SQL commands
# But use the environment variables from the Vault server you configured in the Packer Provisioner phase
# DO NOT HARDCODE SECRETS!
# Watch out for '' vs "" they have different meanings here, we want to have our variables interpreted inside of a string

sudo mysql -e "CREATE DATABASE $WP_DATABASE;"

# Add the three additional statements following the above convention
sudo mysql -e "CREATE USER '$WP_DATABASE_USER'@'localhost' IDENTIFIED BY '$WP_DATABASE_PASSWORD';"
sudo mysql -e "GRANT ALL PRIVILEGES ON $WP_DATABASE.* TO '$WP_DATABASE_USER'@'localhost';"
sudo mysql -e "FLUSH PRIVILEGES;"
