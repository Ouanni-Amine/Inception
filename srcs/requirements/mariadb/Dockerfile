FROM alpine:3.22.4
RUN apk add --no-cache mariadb mariadb-client
COPY ./conf/mariadb-server.cnf /etc/my.cnf.d/
COPY ./tools/script.sh /
RUN chmod +x /script.sh
ENTRYPOINT [ "/script.sh" ]