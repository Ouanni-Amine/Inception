FROM alpine:3.22.4
RUN apk add --no-cache nginx openssl
COPY ./conf/default.conf  /etc/nginx/http.d/default.conf
COPY ./tools/script.sh /
RUN chmod +x /script.sh
ENTRYPOINT [ "/script.sh" ]