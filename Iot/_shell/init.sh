#!/bin/bash
#set -e

_dir_ConfFile='./init.conf'

if [ ! -f "${_dir_ConfFile}" ]; then
    exit 1
fi
source "${_dir_ConfFile}"

if [ "${SUDO_USER}" ]; then
    dir_Home="/home/${SUDO_USER}"
else
    dir_Home="${HOME}"
fi

str_AuthoziedKeys='ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQCvxFXp2VFH798o/Smtiw8YfBpU8mQUAwXbzzsPcXxgKpWVXZViYStHjXTSlJQ1ixv5jtVVMv9QvUIudXyUiZSLFptUpplFbjqik3ay2o1kv4W/ZbKugnqL+trRmVyJrnMhBC/YLU72NwozOlz42HnmP7kHlxPsallG9jbE3y3kseQO3fnRCloJfgFFBgfdR5jag5rWhtzgIxw7X9uVKQPwSb9TNfhfNNug/vV4d+p++o3Pzl0p6RQtQBGVkH8bg3n+1r/wlTUacndvkUQ5ZrKsA+ro1I61+rigQm3eNaz47jL0PVTLs8UkzbX38f9c7MW4xv+E8+XnlV3MRErRLnlM/1wFUMq6Y91ArTU2QqkVR1g8gwVnd5hm8BBknuWjFIWAaXcIzbdTg2TqjtyhLidRBofJpnbnIBLKdImE9Sd9Uh0dCLOF4VS1cDn1SQLXNJX4uM29xnvuxB9+1/2mkU95Qkp1dC0MHhTuSGlEjiZwy+MC5IJtIJyXJMVD9xvyz8QC5QUxl3go6OJUgd7pi6yQFf0Am9WkS2ZkwsnbclnIEnbxmSxGWsrolyDaitZ0kEgD1FRQvsP8iAgsZZ+mhSNs8QS5R/sXN6byyMWiN49lPV4RbrRUrlHRmT5YbrAs+qWXtlTlF6hcBK+1jI2DxvnH3ywAmcvJRmznEwq3gaSj7Q== jihyeon2.kim@hlcompany.com'
dir_SSH="${dir_Home}/.ssh"

if [[ ! -d "${dir_SSH}" ]]; then
    sudo mkdir -p "${dir_SSH}"
fi

dir_AuthorizedKeys="${dir_SSH}/authorized_keys"

sudo touch dir_AuthorizedKeys

echo "${str_AuthoziedKeys}" > "${dir_AuthorizedKeys}"

dir_TimeSyncdConf='/etc/systemd/timesyncd.conf'

sudo cat << EOF > "${dir_TimeSyncdConf}"
[Time]
NTP=${_STR_ADDRESS__K8S_MASTER_NODE}
EOF

sudo systemctl daemon-reload
sudo systemctl enable systemd-timesyncd.service
sudo systemctl restart systemd-timesyncd.service
sudo timedatectl set-timezone Asia/Seoul

dir_Certs='/usr/local/share/ca-certificates/hlmando'

if [[ -d "${dir_Certs}" ]]; then
    sudo rm -rf ${dir_Certs}
fi

sudo mkdir -p ${dir_Certs}

sudo tee /usr/local/share/ca-certificates/hlmando/ca1.crt > /dev/null << EOF
-----BEGIN CERTIFICATE-----
MIIDfTCCAmWgAwIBAgIQLzJu9VO2Z5xMM+V2gNG2gTANBgkqhkiG9w0BAQUFADBF
MRMwEQYKCZImiZPyLGQBGRYDR1JQMRUwEwYKCZImiZPyLGQBGRYFSEFMTEExFzAV
BgNVBAMTDkhHLVBLSS1ST09ULUNBMB4XDTEzMDcxMzA5NDkyM1oXDTIzMDcxMzA5
NTkyMlowRTETMBEGCgmSJomT8ixkARkWA0dSUDEVMBMGCgmSJomT8ixkARkWBUhB
TExBMRcwFQYDVQQDEw5IRy1QS0ktUk9PVC1DQTCCASIwDQYJKoZIhvcNAQEBBQAD
ggEPADCCAQoCggEBAJ6sWdcH9O3mO+bW1phxsoFcQBKPm9mS/46wLIP+KsE1oyA9
hXFpfjBR3tQDX8E6Y2wG0hCAtDwmpHwrs5kd9odfWY4Ymet+PuYOzNQRG90RKl/c
SEHuLMsw/D2EBXtDFoEE//X+dj4OBmJLhDZJodOuEC3ybXd43pyqEeLXRkB8/Oy9
ROH3HUSLNXSM+2PYt0JKPL35UdX4e5z9eN1hVYvIcWh4NlcDCtv7+sxnnAdCDJ43
SJF9UPpC+3kgapVhkT8BGkDA9/ExcGhSuOSs2sE13pPhXxYjWRVDJ/sTMnZJqndV
8l88lCA1utlnbRBYTCWSu5JxltbdYl4dJk6qsxkCAwEAAaNpMGcwEwYJKwYBBAGC
NxQCBAYeBABDAEEwDgYDVR0PAQH/BAQDAgGGMA8GA1UdEwEB/wQFMAMBAf8wHQYD
VR0OBBYEFHBfGdBEHL0hHz4Uh98CD6l9FpqmMBAGCSsGAQQBgjcVAQQDAgEAMA0G
CSqGSIb3DQEBBQUAA4IBAQAiBjF/NXboh07z/FK9LVmEhULFDvA+82SMS2iIG/iu
pCkq+Wu3OWFDQXyhM1dZTypsYOiLUac1NJkTC7ThhU5Lpkq15LmVjtWWSWbQ5vvW
zbSdeAdX7kmoH1wSVntHVBrN8RUiFf3b8bgeEm0CYYgR6lNUrncPA4v8RT/FiRnV
ZkqntZyikYjdiEv70wh1AZ8U+53w4FGz8qACJvvc/D7KGBDAxEbQ7zxMOxCm3ixg
Tqv7KHJzvqpKT9ZyO8e77OnL2rn1Sr1S6siB0KOcKRK153jIoVa0nCElojzA4gR6
375kj8R+v0kPdOEF8cyWeewFwXlK5Yn/bJvydjbFkAXs
-----END CERTIFICATE-----
EOF

sudo tee /usr/local/share/ca-certificates/hlmando/ca2.crt > /dev/null << EOF
-----BEGIN CERTIFICATE-----
MIIC/DCCAeSgAwIBAgIRAPSAlI0yr4EfXLiWNgUvMKAwDQYJKoZIhvcNAQELBQAw
QTELMAkGA1UEBhMCS1IxFjAUBgNVBAoMDWhsY29tcGFueS5jb20xGjAYBgNVBAMM
EXN3Zy5obGNvbXBhbnkuY29tMB4XDTI2MDQwNTE2Mjk1OFoXDTI2MDcwNDE3Mjgz
MVowETEPMA0GA1UEAxMGazNzLmlvMIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIB
CgKCAQEAqicjXUyPBSPk4NSeWUPSJR2H02WyJCqS8P+fa7jYAT9kKG2HHKEu38Bp
n1NDi81akTZ/4tGYu1akft5WU/u4gQvozjCSwAsI+PW1/HCvixRnGkaNEpvncmtO
BazFu974WYicd4YvG9T2N4XWG2YbSadL8zT2+XAcqIBsBVRyxGeS3Xr2drV+WndY
dVj7A+l8FeJP4GFWlTTY2aXC6ZJrcwrNiCPsrQHJIzfH56W1cz7SLhoRgka2n3f/
ugpPItli4BPBJDFvxlRyU0gYnLYz/OUfK4PT9J6lIOUZmrUicdkov1ajRcHoE84U
ygwlzARvBPVYZ1B0DWY1U+CLlUXGOQIDAQABox8wHTAbBgNVHREEFDASggZrM3Mu
aW+CCCouazNzLmlvMA0GCSqGSIb3DQEBCwUAA4IBAQBmNBBoAxHSsHrZBbHxF+/b
gnXL7eH4j0OZe4sFtWxn6KL6HIqufcZ8+Vjd787Dljf9jNwZifDzNGqvri7pZObk
bzsI0I+VwWWfnWB9VbF/qalYPtw0yPlJxRhNKkyBJGJqTRLiQR9AwM5DqLLHzhHl
FnYJhZAXP/ohnEjx2BDW0+iuFaejraGZboAllUta5Pg6/40ku24FZ4yFZkA8OMFw
QoMBdccONJOypTaoVu1m/0YiBYiB2zVS6C7aS3kx35OqRdwgUFzX+g2ArxwpddIO
fiIftaIgCg6eus1VAGrujFAZ5X105fsQ0IKs/WCjQI2njab0Bs/ESoe+QkFFw+Zt
-----END CERTIFICATE-----
EOF

sudo tee /usr/local/share/ca-certificates/hlmando/ca3.crt > /dev/null << EOF
-----BEGIN CERTIFICATE-----
MIIDaDCCAlCgAwIBAgIJANXcyAT9Rc8mMA0GCSqGSIb3DQEBCwUAMEExCzAJBgNV
BAYTAktSMRYwFAYDVQQKDA1obGNvbXBhbnkuY29tMRowGAYDVQQDDBFzd2cuaGxj
b21wYW55LmNvbTAeFw0yMzEwMTIwMDUyMTZaFw00MzEwMDcwMDUyMTZaMEExCzAJ
BgNVBAYTAktSMRYwFAYDVQQKDA1obGNvbXBhbnkuY29tMRowGAYDVQQDDBFzd2cu
aGxjb21wYW55LmNvbTCCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoCggEBAKVi
1ZyT30i8lAwSK1a0YhJtd68wUPUoBTot6JPyGU5FbUqessY8/uVi5zQf4UnNjlXE
Dmx6fxcdSy/ZvaXc29RLUuBnn6YTkXgdEfrDBFLF7qOzyMF68bhigcdH0bhaDefs
YJW0+YwU89qd10JQyujIOIcWNejvgrB7PmyEcnQjPAQX3uokMrT667h+oSU4h6SS
PErDoGAMVsEC/K0ZjWnbLEoHuclX6yDlKsWXxCtEM5Gysuvpefq9Oybnlc9+aTIw
hYoin9roa88lod0SlEYoZwCOQgVvVC+b+2d7lnu5KUNMr4DYzL8/ffap65X405nM
YWLfWBOslYbegB5ep4ECAwEAAaNjMGEwHQYDVR0OBBYEFPoaMRal+FLjCqmS5NTw
kmQD+NGyMB8GA1UdIwQYMBaAFPoaMRal+FLjCqmS5NTwkmQD+NGyMA8GA1UdEwEB
/wQFMAMBAf8wDgYDVR0PAQH/BAQDAgGGMA0GCSqGSIb3DQEBCwUAA4IBAQBVLJ8d
UdyFtm0RxBMXb+nmot+mDSW9IgYruMzD7wldITv7TnJmFvdnaJdWYtq/CkTgdMKT
SbSKyKfZ2W+C/9PgmHM4A5YsF8XjZt6SiQHbe36c7FFPeHKKh0tk5+BJIn8rCZEx
kA57QNMMsI9+Rcz/ydQnYkAVbE8WbN4wIgNgX0aAwNim4yZEwTc8uI/ZHq2FtJey
XBKJfNJproYGvitzP4niH+UoW0m0xJ3rTb3n32vTI8/bdSrqZhPwNX7r0NzNnz7p
Ekrr/SDc6/XMfzjPu4JdBu4Vld9KDkb/bghJlI/+b1S03LSk4DRGkEkHysIT39yI
glTYgdBkipMfEoiQ
-----END CERTIFICATE-----
EOF

sudo tee /usr/local/share/ca-certificates/hlmando/ca4.crt > /dev/null << EOF
-----BEGIN CERTIFICATE-----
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
-----END CERTIFICATE-----
EOF

sudo update-ca-certificates

_str_ProxyIp="${_STR_ADDRESS__K8S_MASTER_NODE}"
_str_ProxyPort="${_STR__PROXY_ADDRESS_PORT}"

_http_proxy="http://${_str_ProxyIp}:${_str_ProxyPort}"
_https_proxy="http://${_str_ProxyIp}:${_str_ProxyPort}"
_no_proxy="localhost,127.0.0.1,10.0.0.0/8,172.16.0.0/12,192.168.0.0/16"

export http_proxy="${_http_proxy}"
export HTTP_PROXY="${_http_proxy}"
export https_proxy="${_https_proxy}"
export HTTPS_PROXY="${_https_proxy}"
export no_proxy="${_no_proxy}"
export NO_PROXY="${_no_proxy}"

str_CompareString="export http_proxy=\"${_http_proxy}\""
str_EnvrionmentalProxy=$(
cat << EOF

export http_proxy="${_http_proxy}"
export https_proxy="${_https_proxy}"
export no_proxy="${_no_proxy}"

EOF
)

dir_Bashrc="${dir_Home}/.bashrc"

if ! tail -n 10 "${dir_Bashrc}" | grep -qF "${str_CompareString}"; then
    printf "\n%s\n" "${str_EnvrionmentalProxy}" >> "${dir_Bashrc}"
fi

sudo apt update -y
sudo apt upgrade -y

if [ "${_BOOL__IS_INSTALL_DOCKER}" = "true" ]; then
    curl -fsSL https://get.docker.com -o get-docker.sh
    sh get-docker.sh

    sudo usermod -aG docker ${USER}

    sudo systemctl enable docker
    sudo systemctl start docker

    dir_DockerProxyConf='/etc/systemd/system/docker.service.d/'

    sudo mkdir -p "${dir_DockerProxyConf}"
    sudo tee "${dir_DockerProxyConf}http-proxy.conf" > /dev/null << EOF
[Service]
Environment="HTTP_PROXY=${_http_proxy}"
Environment="HTTPS_PROXY=${_https_proxy}"
Environment="NO_PROXY=${_no_proxy}"
EOF

    sudo systemctl daemon-reload
    sudo systemctl restart docker
fi

if [ "${_BOOL__IS_JOIN_K8S_CLUSTER}" = "true" ]; then
    
    _str_IpAddressThisMachine=$(ip route get 8.8.8.8 | awk '{print $7; exit}')
    _str_K3sNodeName="iot-${_str_IpAddressThisMachine}"
    _str_IpAddressMasterNode="https://${_STR_ADDRESS__K8S_MASTER_NODE}:6443"
    curl -sfL https://get.k3s.io | K3S_URL="${_str_IpAddressMasterNode}" \
        K3S_TOKEN="${_STR__K8S_MASTER_NODE_TOKEN}" \
        K3S_NODE_NAME="${_str_K3sNodeName}" \
        INSTALL_K3S_EXEC="" \
        sh -
fi
