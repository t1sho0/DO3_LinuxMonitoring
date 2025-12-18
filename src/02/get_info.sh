#!/bin/bash

get_system_parameters() {
    hostName=$(hostname) 
    timeZone=$(cat /etc/timezone)
    user=$(whoami)
    oS=$(cat /etc/os-release | grep "PRETTY_NAME" | cut -d '=' -f2 | tr -d '"')
    date=$(date +"%Y-%m-%d %H:%M:%S")
    uptime=$(uptime -p | sed 's/^up //; s/ days,/d/;; s/ hours,/h/; s/ minutes/m/; s/ hour,/h/; s/ minute,/m/')
    uptimeSec=$(cat /proc/uptime | awk '{print int($1)}')
    ip=$(ip -4 addr show enp2s0 | grep -oP '(?<=inet\s)\d+(\.\d+){3}') 
    ipMask=$(ip -4 addr show enp2s0 | grep -oP '(?<=inet\s)\d+(\.\d+){3}\/\d+' | grep -oP '\/\d+') 
    ipGateway=$(ip route | grep default | awk '{print $3}') 
    ramTotal=$(free -m | grep Mem: | awk '{print $2}')
    ramUsed=$(free -m | awk 'NR==2{print $3}')
    ramFree=$(free -m | awk 'NR==2{print $4}')
    spaceRoot=$(df -h / | grep / | awk '{print $2}')
    spaceRootUsed=$(df -h / | grep / | awk '{print $3}')
    spaceRootFree=$(df -h / | grep / | awk '{print $4}')

    echo "HOSTNAME: $hostName
TIMEZONE: $timeZone
USER: $user
OS: $oS
DATE: $date
UPTIME: $uptime
UPTIME_SEC: $uptimeSec
IP: $ip
MASK: $ipMask
GATEWAY: $ipGateway
RAM_TOTAL: $ramTotal
RAM_USED: $ramUsed
RAM_FREE: $ramFree
SPACE_ROOT: $spaceRoot
SPACE_ROOT_USED: $spaceRootUsed
SPACE_ROOT_FREE: $spaceRootFree"
}

# get_system_parameters