#!/bin/bash
log="/usr/local/share/lsdap/logs/ssh_hosts.logs"
if [[ $(tail -n +2 $log | sort) == "" ]]; then
    echo "No SSH credentials found."
    exit
fi

if [[ "$1" == "ls" ]]; then
    tail -n +2 $log | sort
    exit
fi

clientip=$(tail -n +2 /usr/local/share/lsdap/logs/ip_hosts.logs | grep $1 | awk '{print $2}' | awk -F'/' '{print $1}')
clientpassword=$(tail -n +2 /usr/local/share/lsdap/logs/ssh_hosts.logs | grep $1 | awk '{print $2}')

sshpass -p "$clientpassword" ssh -o StrictHostKeyChecking=no sshuser@$clientip
