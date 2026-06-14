#!/bin/bash

# VARS
lsdapdir="/usr/local/share/lsdap"
logs="$lsdapdir/logs"

#---------------------------------------

logSSH="$logs/ssh_hosts.logs"
logAnyDesk="$logs/ad_hosts.logs"
logIH="$logs/ip_hosts.logs"
logError="$logs/error.logs"

# Asegurar que el directorio de logs exista si corre como root de cero
mkdir -p "$logs"

# Escuchar de forma permanente
ncat -lk --ssl 45678 2>> "$logError" | while IFS= read -r linea; do
    case "$linea" in
        "ssh:"*)
            echo "${linea#ssh: }" >> "$logSSH"
            chmod 700 "$logIH"
            echo "SSH Credentials added."
            ;;

        "ad:"*)
            echo "${linea#ad: }" >> "$logAnyDesk"
            chmod 700 "$logAnyDesk"
            echo "AnyDesk Credentials added."
            ;;

        "ih:"*)
            hostname=$(echo "${linea#ih: }" | awk '{print $1}')
            echo 
            if [[ $(cat "/usr/local/share/lsdap/logs/ip_hosts.logs" | grep "$hostname") ]]; then
                sed -i "/$hostname/d" /usr/local/share/lsdap/logs/ip_hosts.logs
            fi
            echo "${linea#ih: }" >> "$logIH"
            chmod 700 "$logIH"
            echo "IP-Host relation added."
            ;;

        *)
            echo "$linea" >> "$logError"
            ;;
    esac
done