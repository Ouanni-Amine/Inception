#!/bin/sh

cd /var/www/html

curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
chmod +x wp-cli.phar
mv wp-cli.phar /usr/local/bin/wp

echo "memory_limit = 512M" > /etc/php83/conf.d/memory.ini
if [ ! -f /var/www/html/wp-config.php ]; then
	wp core download --allow-root
	cp /wp-config.php /var/www/html/wp-config.php

	sed -i "s/DB_NAME_HERE/$DB_NAME/"   wp-config.php
	sed -i  "s/DB_USER_HERE/$DB_USR/"  wp-config.php
	sed -i "s/DB_PWD_HERE/$DB_PWD/"    wp-config.php

	wp core install --url=$DOMAIN_NAME --title=$WP_TITLE \
	--admin_user=$WP_ADMIN_USR --admin_password=$WP_ADMIN_PWD \
	--admin_email=$WP_ADMIN_MAIL --skip-email --allow-root

	wp user create $WP_USR $WP_USR_MAIL --role=author --user_pass=$WP_USR_PWD --allow-root

	wp theme install twentyeleven --activate --allow-root
	wp plugin install redis-cache --activate --allow-root
	wp redis enable --allow-root
fi

sed -i 's/listen = 127.0.0.1:9000/listen = 9000/' /etc/php83/php-fpm.d/www.conf

chown -R nobody:nobody /var/www/html

exec /usr/sbin/php-fpm83 -F