#!/bin/sh

GID=$(stat -c '%g' /var/run/docker.sock)
if ! getent group "$GID" > /dev/null 2>&1; then
	addgroup -g "$GID" dockersock
fi
addgroup netdata dockersock
exec netdata -D