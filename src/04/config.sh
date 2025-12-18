#!/bin/bash

get_font_color_ansi() {
    local color_number="$1"
    local ansi_code=""

    case "$color_number" in 
        1) ansi_code="37" ;; # White
        2) ansi_code="31" ;; # Red
        3) ansi_code="32" ;; # Green
        4) ansi_code="34" ;; # Blue
        5) ansi_code="35" ;; # Purple
        6) ansi_code="30" ;; # Black
    esac

    echo "$ansi_code"
}

get_background_ansi() {
    local color_number="$1"
    local ansi_code=""

    case "$color_number" in 
        1) ansi_code="47" ;; # White
        2) ansi_code="41" ;; # Red
        3) ansi_code="42" ;; # Green
        4) ansi_code="44" ;; # Blue
        5) ansi_code="45" ;; # Purple
        6) ansi_code="40" ;; # Black
    esac

    echo "$ansi_code"
}

get_color_name() {
    local color_number="$1"
    case "$color_number" in
        1) echo "white" ;;
        2) echo "red" ;;
        3) echo "green" ;;
        4) echo "blue" ;;
        5) echo "purple" ;; 
        6) echo "black" ;;
        *) echo "unknown" ;;
    esac
}



