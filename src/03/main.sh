#!/bin/bash
. get_info.sh
. config.sh

if [ $# -eq 4 ]; then
    if [ $1 -ne $2 ] && [ $3 -ne $4 ]; then
        vnB=$(get_background_ansi $1)
        vnF=$(get_font_color_ansi $2)
        vB=$(get_background_ansi $3)
        vF=$(get_font_color_ansi $4)
        
        get_system_parameters $vnB $vnF $vB $vF

    else
        echo -e "\e[33mYou entered two same color numbers for one line, please change the color number for background or text :) \e[0m"

    fi
else
    echo -e "\e[33myou didn't enter enough arguments\e[0m"
fi
