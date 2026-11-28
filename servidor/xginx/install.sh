#!/bin/bash
apt update -y
apt-get install -y nginx
systemctl enable --now nginx
echo "<h1>bienvenidos a la pagina web de nginx de ${entorno}</h1>" > /var/www/html/index.html
