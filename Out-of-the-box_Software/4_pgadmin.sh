#!/bin/bash

# =====================================================
# environmental variables for central-metadata_resource_mgt
# =====================================================
source ../Environmental_Variables/.env.postgres

# =====================================================
# environmental variables for central-data_visualization  
# =====================================================
source ../Environmental_Variables/.env.pgadmin

# =====================================================
# environmental variables for central-env.common
# =====================================================
source ../Environmental_Variables/.env.common

echo ""
echo "##############################################################"
echo "Init to connect postgresql file for data_visualization:"
echo ""

cat <<EOR > $PWD/servers.json
{
    "Servers": {
        "1": {
            "Name": "aiml_metadata",
            "Group": "Servers",
            "Host": "${CENTRAL_STORAGE_IP}",
            "Port": ${METADATA_POSTGRES_CONTAINER_PORT},
            "MaintenanceDB": "${METADATA_POSTGRES_DB}",
            "Username": "${METADATA_POSTGRES_USER}",
            "Password": "${METADATA_POSTGRES_PASSWORD}",
            "SSLMode": "prefer"
        },
        "2": {
            "Name": "aiml_authenticate",
            "Group": "Servers",
            "Host": "${CENTRAL_STORAGE_IP}",
            "Port": ${AUTHENTICATE_MIDDLEWARE_POSTGRES_CONTAINER_PORT},
            "MaintenanceDB": "${AUTHENTICATE_MIDDLEWARE_POSTGRES_DB}",
            "Username": "${AUTHENTICATE_MIDDLEWARE_POSTGRES_USER}",
            "Password": "${AUTHENTICATE_MIDDLEWARE_POSTGRES_PASSWORD}",
            "SSLMode": "prefer"
        }
    }
}
EOR

echo "##############################################################"

echo ""
echo "##############################################################"
echo "Use docker to insatll dpage/pgadmin4 for data_visualization:"
echo ""
docker rm -f ${PGADMIN_CONTAINER_NAME}

docker run \
    --restart=always \
    --name ${PGADMIN_CONTAINER_NAME} \
    -p ${PGADMIN_CONTAINER_PORT}:80 \
    -v $PWD/servers.json:/pgadmin4/servers.json \
    -e PGADMIN_SERVER_JSON_FILE=/pgadmin4/servers.json \
    -e PGADMIN_DEFAULT_EMAIL=${PGADMIN_DEFAULT_EMAIL} \
    -e PGADMIN_DEFAULT_PASSWORD=${PGADMIN_DEFAULT_PASSWORD}\
    -d dpage/pgadmin4

echo "##############################################################"
