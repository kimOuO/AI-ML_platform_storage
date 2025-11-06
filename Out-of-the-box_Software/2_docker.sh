#!/bin/bash

echo ""
echo "##############################################################"
echo "Insatll docker 20.10.21 :"
echo ""
apt install docker.io=27.5.1-0ubuntu3~22.04.2 -y
chmod 777 /var/run/docker.sock
usermod -aG docker $USER

echo "##############################################################"
