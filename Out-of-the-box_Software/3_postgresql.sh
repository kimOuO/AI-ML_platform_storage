#!/bin/bash

# =====================================================
# environmental variables for central-metadata_resource_mgt
# =====================================================
source ../Environmental_Variables/.env.postgres

echo ""
echo "##############################################################"
echo "Use docker to insatll postgresql:13 for metadata_resource_mgt :"
echo ""
docker rm -f ${METADATA_POSTGRES_CONTAINER_NAME}

docker run \
    --restart=always \
    --name ${METADATA_POSTGRES_CONTAINER_NAME} \
    -p ${METADATA_POSTGRES_CONTAINER_PORT}:5432 \
    -v ${METADATA_POSTGRES_DB_BACKUP_PATH}:/var/lib/postgresql/data \
    -e POSTGRES_DB=${METADATA_POSTGRES_DB} \
    -e POSTGRES_USER=${METADATA_POSTGRES_USER} \
    -e POSTGRES_PASSWORD=${METADATA_POSTGRES_PASSWORD} \
    -itd postgres:13

echo "##############################################################"

echo ""
echo "##############################################################"
echo "Use docker to insatll postgresql:13 for permission_mgt :"
echo ""
docker rm -f ${AUTHENTICATE_MIDDLEWARE_POSTGRES_CONTAINER_NAME}

docker run \
    --restart=always \
    --name ${AUTHENTICATE_MIDDLEWARE_POSTGRES_CONTAINER_NAME} \
    -p ${AUTHENTICATE_MIDDLEWARE_POSTGRES_CONTAINER_PORT}:5432 \
    -v ${AUTHENTICATE_MIDDLEWARE_POSTGRES_DB_BACKUP_PATH}:/var/lib/postgresql/data \
    -e POSTGRES_DB=${AUTHENTICATE_MIDDLEWARE_POSTGRES_DB} \
    -e POSTGRES_USER=${AUTHENTICATE_MIDDLEWARE_POSTGRES_USER} \
    -e POSTGRES_PASSWORD=${AUTHENTICATE_MIDDLEWARE_POSTGRES_PASSWORD} \
    -itd postgres:13

echo "##############################################################"
