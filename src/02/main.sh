#!/bin/bash
. get_info.sh

get_system_parameters

echo "Do u want save this data on file write Y/N"
read answer

if [ $answer == y ] || [ $answer == Y ]; then 
    FILE_NAME="$(date +"%d_%m_%y_%H_%M_%S").status"
    get_system_parameters > "$FILE_NAME"
    echo "Data saved 👾"
    exit 0
else
    echo "Data doesn't saved 🛑"
    exit 1
fi
