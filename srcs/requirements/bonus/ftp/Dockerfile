FROM alpine:3.22.4
RUN apk add --no-cache vsftpd
COPY ./tools/script.sh /
RUN chmod +x /script.sh
COPY ./conf/ftp-custom.conf /etc/
ENTRYPOINT [ "/script.sh" ]