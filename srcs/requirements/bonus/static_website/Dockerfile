FROM alpine:3.22.4
RUN apk add --no-cache nginx
COPY ./conf/default.conf  /etc/nginx/http.d/default.conf
COPY ./conf/code /var/www/html
ENTRYPOINT [ "nginx", "-g" , "daemon off;" ]