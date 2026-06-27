FROM alpine:3.22.4
RUN apk add --no-cache redis
COPY ./conf/redis-custom.conf /etc/
ENTRYPOINT [ "redis-server" , "/etc/redis-custom.conf" ]