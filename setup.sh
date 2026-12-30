#!/bin/bash

if [ $# -eq 0 ]; then
    echo "Usage: sudo ./setup.sh N"
    exit 1
fi

N=$1

groupadd sales$N
groupadd hr$N

useradd -m ali$N
useradd -m sara$N
useradd -m omar$N
useradd -m zara$N

usermod -aG sales$N ali$N
usermod -aG sales$N sara$N

usermod -aG hr$N omar$N
usermod -aG hr$N zara$N

mkdir -p /srv/sales$N
mkdir -p /srv/hr$N

chown root:sales$N /srv/sales$N
chown root:hr$N /srv/hr$N

chmod 2770 /srv/sales$N
chmod 2770 /srv/hr$N

mkdir -p /srv/backups
chown root:root /srv/backups
chmod 700 /srv/backups
