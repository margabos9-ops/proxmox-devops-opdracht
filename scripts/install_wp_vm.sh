#!/bin/bash
set -e

# ============================================
# WordPress installatie script voor VM (Klant 2)
# ============================================

# Variabelen (later via Ansible te vullen)
WP_DB_NAME="wordpress"
WP_DB_USER="wpuser"
WP_DB_PASS="CHANGE_ME"
WP_URL="http://localhost"

echo "[1/10] Updates uitvoeren..."
apt update -y
apt upgrade -y

echo "[2/10] Apache + PHP installeren..."
apt install -y apache2 php php-mysql php-curl php-xml php-gd php-mbstring php-zip php-intl php-soap php-bcmath

echo "[3/10] MariaDB client installeren..."
apt install -y mariadb-client

echo "[4/10] Apache configureren..."
systemctl enable apache2
systemctl start apache2

echo "[5/10] WordPress downloaden..."
cd /var/www/html
rm -rf *
wget https://wordpress.org/latest.tar.gz
tar -xzf latest.tar.gz
mv wordpress/* .
rm -rf wordpress latest.tar.gz

echo "[6/10] wp-config aanmaken..."
cp wp-config-sample.php wp-config.php
sed -i "s/database_name_here/$WP_DB_NAME/" wp-config.php
sed -i "s/username_here/$WP_DB_USER/" wp-config.php
sed -i "s/password_here/$WP_DB_PASS/" wp-config.php

echo "[7/10] Bestandsrechten instellen..."
chown -R www-data:www-data /var/www/html
chmod -R 755 /var/www/html

echo "[8/10] Firewall instellen..."
apt install -y ufw
ufw allow 22/tcp
ufw allow 80/tcp
ufw allow 443/tcp
ufw --force enable

echo "[9/10] SSH-key user aanmaken..."
USERNAME="wpadmin"
useradd -m -s /bin/bash $USERNAME || true
mkdir -p /home/$USERNAME/.ssh
chmod 700 /home/$USERNAME/.ssh

# LET OP: authorized_keys wordt later via Ansible gevuld
touch /home/$USERNAME/.ssh/authorized_keys
chmod 600 /home/$USERNAME/.ssh/authorized_keys
chown -R $USERNAME:$USERNAME /home/$USERNAME/.ssh

echo "[10/10] Monitoring agent installeren..."
apt install -y check-mk-agent || true

echo "Klaar! WordPress VM is volledig geïnstalleerd."
