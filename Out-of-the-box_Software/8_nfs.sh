#!/bin/bash

# =====================================================
# environmental variables for central-env.common
# =====================================================
source ../Environmental_Variables/.env.common

# =====================================================
# rm NFS and NFS server settings /etc/exports
# =====================================================
rm -r $NFS_SERVER_PATH
rm -r /etc/exports

echo ""
echo "##############################################################"
echo "Install nfs-kernel-server=1:2.6.1-1ubuntu1.2 :"
echo ""
apt install nfs-kernel-server=1:2.6.1-1ubuntu1.2 -y --allow-downgrades

echo "##############################################################"

echo ""
echo "##############################################################"
echo "Configure the NFS server settings :"
echo ""
mkdir -p ${NFS_SERVER_PATH}

echo "${NFS_SERVER_PATH} *(rw,no_subtree_check,no_root_squash)" | tee -a /etc/exports

systemctl enable --now nfs-server
exportfs -ar

echo "##############################################################"
