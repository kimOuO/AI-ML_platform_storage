#!/bin/bash

# =====================================================
# environmental variables for central-env.common
# =====================================================
source ../Environmental_Variables/.env.common

echo ""
echo "##############################################################"
echo "Download and unzip harbor offline installer v2.2.2 :"
echo ""
rm harbor-offline-installer-v2.2.2.tgz
rm -r harbor
rm -r /harbor

wget https://github.com/goharbor/harbor/releases/download/v2.2.2/harbor-offline-installer-v2.2.2.tgz
tar xvf harbor-offline-installer-v2.2.2.tgz

echo "##############################################################"

echo ""
echo "##############################################################"
echo "Configure harbor settings :"
echo ""
cd harbor

mv harbor.yml.tmpl harbor.yml

sed -i '0,/reg\.mydomain\.com/s//'"${CENTRAL_STORAGE_IP}"'/' harbor.yml # reg.mydomain.com -> # CENTRAL_STORAGE_IP
sed -i '0,/80/{//n;s/80/'"${HARBOR_CONTAINER_PORT}"'/}' harbor.yml # 80 -> # HARBOR_CONTAINER_PORT
sed -i '0,/\/data/{s/\/data/\/harbor/}' harbor.yml # /data -> # /harbor

sed -i '12,18s/^/# /' harbor.yml # # 12 ~ 18 row
echo "##############################################################"

echo ""
echo "##############################################################"
echo "Build harbor v2.2.2 :"
echo ""
docker ps -a | grep goharbor | awk '{print $1}' | xargs -r docker stop
docker ps -a | grep goharbor | awk '{print $1}' | xargs -r docker rm

bash $PWD/prepare
bash $PWD/install.sh

echo "##############################################################"
