#!/bin/sh

adduser -D -u "${HOST_UID}" -h /var/www/html -s /bin/false "${FTP_USER}" 2>/dev/null || true
echo "${FTP_USER}:${FTP_PASS}" | chpasswd
mkdir -p /var/www/html
# chown -R "${FTP_USER}:${FTP_USER}" /var/www/html
echo "${FTP_USER}" > /etc/vsftpd.userlist

exec vsftpd /etc/vsftpd/vsftpd.conf
