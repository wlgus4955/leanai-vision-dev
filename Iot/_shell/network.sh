#!/bin/bash
#set -e

_dir_ConfFile='./network.conf'

if [ ! -f "${_dir_ConfFile}" ]; then
    exit 1
fi
source "${_dir_ConfFile}"

sudo rfkill unblock wifi
sudo ip link set wlan0 up

sudo nmcli radio wifi off
sudo nmcli radio wifi on
sleep 2 

sudo nmcli connection delete "${_STR__NMCLI_PROFILE}" 2>/dev/null || true

sudo nmcli connection add type wifi con-name "${_STR__NMCLI_PROFILE}" ifname wlan0 ssid "${_STR_SSID__NETWORK}"

sudo nmcli connection modify "${_STR__NMCLI_PROFILE}" wifi-sec.key-mgmt sae wifi-sec.psk "${_STR__NETWORK_PASSWORD}"

sudo nmcli connection modify "${_STR__NMCLI_PROFILE}" \
    802-11-wireless.bssid "${_STR_BSSID__NETWORK}" \
    ipv4.method manual \
    ipv4.addresses "${_STR_IPV4_ADDRESS__THIS_MACHINE}/24" \
    ipv4.gateway "${_STR_IPV4_ADDRESS__GATEWAY}" \
    ipv4.dns 191.1.10.100,191.1.10.101 \
    connection.autoconnect yes \
    connection.autoconnect-retries 0 \
    802-11-wireless.powersave 2

sudo nmcli connection up "${_STR__NMCLI_PROFILE}"

sudo tee /usr/local/bin/wifi-watchdog.sh > /dev/null << EOF
#!/bin/bash

_str_AddressIpv4Gateway="${_STR_IPV4_ADDRESS__GATEWAY}"
_str_NmcliProfile="${_STR__NMCLI_PROFILE}"

if ! ping -c 3 -W 10 \${_str_AddressIpv4Gateway} > /dev/null 2>&1; then
    nmcli connection down "\${_str_NmcliProfile}" 2>/dev/null
    nmcli radio wifi off
    sleep 3
    nmcli radio wifi on
    sleep 3
    nmcli connection up "\${_str_NmcliProfile}"
fi
EOF

sudo chmod +x /usr/local/bin/wifi-watchdog.sh

(sudo crontab -l 2>/dev/null | grep -v "/usr/local/bin/wifi-watchdog.sh"; echo "*/10 * * * * /usr/local/bin/wifi-watchdog.sh") | sudo crontab -