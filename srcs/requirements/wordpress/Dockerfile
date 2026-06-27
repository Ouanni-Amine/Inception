FROM alpine:3.22.4
RUN apk add --no-cache php83-fpm php83 php83-phar php83-mysqli curl php83-iconv php83-pecl-redis php83-ctype
COPY ./tools/script.sh /
COPY ./conf/wp-config.php /wp-config.php
RUN chmod +x /script.sh
ENTRYPOINT [ "/script.sh" ]