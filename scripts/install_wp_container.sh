#!/bin/bash
set -e

# ============================
# WordPress installatie script
# Voor LXC containers (Klant 1)
# ============================

# Variabelen (later via Ansible te vullen)
WP_DB_NAME="wordpress"
WP_DB_USER="wpuser"
WP_DB_PASS="CHANGE_ME"
WP_URL="http://localhost"

echo "[1/8] Updates uitvoeren..."
apt update -y
apt upgrade -y

echo "[2/8] Apache + PHP installeren..."
apt install -y apache2 php php-mysql php-curl php-xml php-gd php-mbstring php-zip

echo "[3/8] MariaDB client installeren..."
apt install -y mariadb-client

echo "[4/8] WordPress downloaden..."
cd /var/www/html
rm -rf *
wget https://wordpress.org/latest.tar.gz
tar -xzf latest.tar.gz
mv wordpress/* .
rm -rf wordpress latest.tar.gz

echo "[5/8] wp-config aanmaken..."
cp wp-config-sample.php wp-config.php
sed -i "s/database_name_here/$WP_DB_NAME/" wp-config.php
sed -i "s/username_here/$WP_DB_USER/" wp-config.php
sed -i "s/password_here/$WP_DB_PASS/" wp-config.php

echo "[6/8] Bestandsrechten instellen..."
chown -R www-data:www-data /var/www/html
chmod -R 755 /var/www/html

echo "[7/8] Firewall instellen..."
apt install -y ufw
ufw allow 22/tcp
ufw allow 80/tcp
ufw --force enable

echo "[8/8] Monitoring agent installeren..."
apt install -y check-mk-agent || true

echo "Klaar! WordPress container is geïnstalleerd."
