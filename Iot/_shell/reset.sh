#!/bin/bash

if [ "${SUDO_USER}" ]; then
    dir_Home="/home/${SUDO_USER}"
    user_Name="${SUDO_USER}"
else
    dir_Home="${HOME}"
    user_Name="$(whoami)"
fi

PROJECT_DIR="${dir_Home}/camera_project"
SERVICE_NAME="lean_ai_vision"
dir_Bashrc="${dir_Home}/.bashrc"
dir_AuthorizedKeys="${dir_Home}/.ssh/authorized_keys"

sudo systemctl stop ${SERVICE_NAME}.service 2>/dev/null
sudo systemctl disable ${SERVICE_NAME}.service 2>/dev/null
sudo rm -f /etc/systemd/system/${SERVICE_NAME}.service
sudo systemctl daemon-reload

sudo rm -rf /usr/local/share/ca-certificates/hlmando
sudo update-ca-certificates --fresh

sudo timedatectl set-ntp true

rm -rf "${PROJECT_DIR}"

sed -i "/192.168.1.1/d" "${dir_Bashrc}"
sed -i "/_proxy=/d" "${dir_Bashrc}"

if [ -f "${dir_AuthorizedKeys}" ]; then
    sed -i "/jihyeon2.kim@hlcompany.com/d" "${dir_AuthorizedKeys}"
fi

echo "Cleanup complete!"