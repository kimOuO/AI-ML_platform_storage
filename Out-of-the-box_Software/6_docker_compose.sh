#!/bin/bash

echo ""
echo "##############################################################"
echo "Insatll docker-compose 1.29.2 :"
echo ""
curl -L "https://github.com/docker/compose/releases/download/1.29.2/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
chmod +x /usr/local/bin/docker-compose

echo "##############################################################"
