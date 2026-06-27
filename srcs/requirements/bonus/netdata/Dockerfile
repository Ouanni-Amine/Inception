FROM alpine:3.22.4
RUN apk add --no-cache netdata docker-cli
COPY ./tools/script.sh /
RUN chmod +x /script.sh
COPY ./conf/netdata.conf /etc/netdata/netdata.conf
ENTRYPOINT [ "/script.sh" ]