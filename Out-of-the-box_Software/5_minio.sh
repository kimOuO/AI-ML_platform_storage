#!/bin/bash

# =====================================================
# environmental variables for central-file_resource_mgt 
# =====================================================
source ../Environmental_Variables/.env.minio

echo ""
echo "##############################################################"
echo "Use docker to insatll console and init to connect console for file_resource_mgt:"
echo ""
sudo docker rm -f ${MINIO_CONTAINER_NAME}

sudo docker run \
    --restart=always \
    --name ${MINIO_CONTAINER_NAME} \
    -p ${MINIO_CONTAINER_PORT}:9000 \
    -p ${MINIO_CONSOLE_PORT}:9001 \
    -v ${MINIO_BACKUP_PATH}:/data \
    -e MINIO_ROOT_USER=${MINIO_ROOT_USER} \
    -e MINIO_ROOT_PASSWORD=${MINIO_ROOT_PASSWORD} \
    -itd quay.io/minio/minio server /data --console-address ":9001"

echo "##############################################################"
