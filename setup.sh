#!/bin/bash

sudo groupadd -g 82 www-alpine
sudo useradd -u 82 -g 82 www-alpine

chown -R www-alpine:www-alpine html
find html -type d -exec chmod 755 {} \;
find html -type f -exec chmod 644 {} \;
chmod 640 html/wp-config.php