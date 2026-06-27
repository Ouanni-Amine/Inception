#!/bin/sh

if ! id "$FTP_USR" > /dev/null 2>&1; then
	adduser -D "$FTP_USR"
	echo "$FTP_USR:$FTP_PWD" | chpasswd
fi

exec vsftpd /etc/ftp-custom.conf