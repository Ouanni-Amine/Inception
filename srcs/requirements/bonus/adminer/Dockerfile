FROM alpine:3.22.4
RUN apk add --no-cache curl php83 php83-mysqli php83-session
COPY ./tools/script.sh /
RUN chmod +x /script.sh
ENTRYPOINT [ "/script.sh" ]