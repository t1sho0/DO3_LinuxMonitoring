#!/bin/bash

get_system_parameters() {
    local BG_NAME_CODE="$1"
    local FG_NAME_CODE="$2"
    local BG_VALUE_CODE="$3"
    local FG_VALUE_CODE="$4"

    RESET_COLOR="\e[0m"

    hostName=$(hostname)
    timeZone=$(cat /etc/timezone)
    user=$(whoami)
    oS=$(grep "PRETTY_NAME" /etc/os-release | cut -d '=' -f2 | tr -d '"')
    date=$(date +"%Y-%m-%d %H:%M:%S")
    uptime=$(uptime -p | sed 's/^up //; s/ days,/d/; s/ hours,/h/; s/ minutes/m/; s/ hour,/h/; s/ minute,/m/')
    uptimeSec=$(awk '{print int($1)}' /proc/uptime)
    ip=$(ip -4 addr show | grep -oP '(?<=inet\s)\d+(\.\d+){3}' | head -n 1)
    ipMask=$(ip -4 addr show | grep -oP '(?<=inet\s)\d+(\.\d+){3}/\d+' | grep -oP '/\d+' | head -n 1)
    ipGateway=$(ip route | grep default | awk '{print $3}')
    ramTotal=$(free -m | awk '/Mem:/ {print $2}')
    ramUsed=$(free -m | awk '/Mem:/ {print $3}')
    ramFree=$(free -m | awk '/Mem:/ {print $4}')
    spaceRoot=$(df -h / | awk 'NR==2 {print $2}')
    spaceRootUsed=$(df -h / | awk 'NR==2 {print $3}')
    spaceRootFree=$(df -h / | awk 'NR==2 {print $4}')

    for info in \
        "HOSTNAME:$hostName" \
        "TIMEZONE:$timeZone" \
        "USER:$user" \
        "OS:$oS" \
        "DATE:$date" \
        "UPTIME:$uptime" \
        "UPTIME_SEC:$uptimeSec" \
        "IP:$ip" \
        "MASK:$ipMask" \
        "GATEWAY:$ipGateway" \
        "RAM_TOTAL:${ramTotal}MB" \
        "RAM_USED:${ramUsed}MB" \
        "RAM_FREE:${ramFree}MB" \
        "SPACE_ROOT:${spaceRoot}" \
        "SPACE_ROOT_USED:${spaceRootUsed}" \
        "SPACE_ROOT_FREE:${spaceRootFree}"; do

        param_name="${info%%:*}"
        param_value="${info#*:}"

        echo -e "\e[${BG_NAME_CODE}m\e[${FG_NAME_CODE}m${param_name}${RESET_COLOR}: \e[${BG_VALUE_CODE}m\e[${FG_VALUE_CODE}m${param_value}${RESET_COLOR}"
    done
}

# get_system_parameters