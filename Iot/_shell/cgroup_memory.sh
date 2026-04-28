#!/bin/bash
#set -e

dir_BootCommand='/boot/firmware/cmdline.txt'
str_CgroupMemory=' cgroup_memory=1 cgroup_enable=memory'

if [ ! -f "${dir_BootCommand}" ]; then
    exit 1
fi

if grep -qF "${str_CgroupMemory}" "${dir_BootCommand}"; then
    exit 1
else
    if ! sudo sed -i "s/\$/ ${str_CgroupMemory}/" "${dir_BootCommand}"; then
        echo 'Permission Error'
        exit 1
    fi
fi

sleep 2
sudo reboot
