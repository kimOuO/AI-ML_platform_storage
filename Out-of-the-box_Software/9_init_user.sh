#!/bin/bash

# =====================================================
# environmental variables for central-metadata_resource_mgt
# =====================================================
source ../Environmental_Variables/.env.postgres

# =====================================================
# environmental variables for central-env.common
# =====================================================
source ../Environmental_Variables/.env.common

echo ""
echo "##############################################################"
echo "Create harbor mitlab user :"
echo ""

BASE_URL="http://$CENTRAL_STORAGE_IP:$HARBOR_CONTAINER_PORT/api/v2.0/"
admin_account="admin"
admin_pasword="Harbor12345"

AUTH_HEADER=$(echo -n "$admin_account:$admin_pasword" | base64)

check_user_id_exists() {
    local user_id=$1
    local check_url="${BASE_URL}users/$user_id"

    RESPONSE=$(curl -s -o /dev/null -w "%{http_code}" -X GET "$check_url" \
        -H "Authorization: Basic $AUTH_HEADER" \
        -H "Content-Type: application/json")

    if [ "$RESPONSE" -eq 200 ]; then
        return 0 
    else
        return 1 
    fi
}

generate_unique_user_id() {
    local user_id
    while true; do
        user_id=$(shuf -i 1-10000 -n 1)
        if ! check_user_id_exists "$user_id"; then
            break
        fi
    done
    echo $user_id
}

generate_salt() {
    # method 1
    openssl rand -hex 8

    # method 2
    # uuidgen | tr -d '-' | cut -c 1-16
    #method 3
    # cat /dev/urandom | tr -dc 'a-f0-9' | fold -w 16 | head -n 1
}

USER_ID=$(generate_unique_user_id)
RESET_UUID=$(uuidgen)
CREATION_TIME=$(date -u +"%Y-%m-%dT%H:%M:%SZ") 
UPDATE_TIME=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
SALT=$(generate_salt)

JSON_DATA=$(cat <<EOF
{
"username": "$HARBOR_USER",
"comment": "MITLAB 6G Platform",
"update_time": "$UPDATE_TIME",
"password": "$HARBOR_PASSWORD",
"user_id": $USER_ID,
"realname": "Test User",
"deleted": false,
"creation_time": "$CREATION_TIME",
"admin_role_in_auth": true,
"role_id": 1,
"sysadmin_flag": true,
"role_name": "MITLAB",
"reset_uuid": "$RESET_UUID",
"Salt": "${SALT}",
"email": "6G@example.com"
}
EOF
)

# start container about harbor
docker ps -a | grep goharbor | awk '{print $1}' | xargs -r docker start
echo "waiting harbor restart"
sleep 10

RESPONSE=$(curl -s -w "%{http_code}" -o /dev/null -X POST "${BASE_URL}users" \
    -H "Authorization: Basic $AUTH_HEADER" \
    -H "Content-Type: application/json" \
    -d "$JSON_DATA")

if [ "$RESPONSE" -eq 201 ]; then
    echo "Test user created successfully with user_id: $USER_ID."
else
    echo "Failed to create test user. HTTP Status Code: $RESPONSE"
fi

echo "##############################################################"
