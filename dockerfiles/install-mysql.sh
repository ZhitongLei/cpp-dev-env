#!/usr/bin/env bash

set -e

export DEBIAN_FRONTEND="noninteractive"

apt-get update -y && apt-get dist-upgrade -y

apt install mysql-server -y
apt-get install libmysqlclient-dev -y

systemctl enable mysql
systemctl start mysql

service mysqld stop
service mysqld start 
