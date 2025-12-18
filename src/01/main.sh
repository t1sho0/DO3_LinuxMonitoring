#!/bin/bash

if [ -n "$1" ]; then
    if [ $# -gt 1 ]; then 
        echo "U enter so many parametrs pls write one parametr"
        exit 1
    else
        if [[ "$1" =~ ^[0-9]+$ ]]; then
            echo "$1 It's a number, pls try again and write a command"
            exit 2
        else 
            echo $1
            exit 0
        fi
    fi
else 
    echo "U write nothing pls write a command"
    exit 3
fi

