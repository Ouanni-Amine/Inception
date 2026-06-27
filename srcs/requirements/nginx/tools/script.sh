#!/bin/sh

openssl req -x509 -nodes -days 365 -newkey rsa:2048 -keyout /etc/ssl/private/aouanni.key -out /etc/ssl/private/aouanni.crt -subj "/C=MO/L=KH/O=1337/OU=E3/CN=$DOMAIN_NAME"
exec nginx -g "daemon off;"