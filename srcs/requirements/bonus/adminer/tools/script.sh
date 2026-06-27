#!/bin/sh

mkdir -p /var/www/adminer
cd /var/www/adminer
curl -L -o index.php https://www.adminer.org/latest.php

exec php -S 0.0.0.0:8080