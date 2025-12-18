#!/bin/bash
. get_info.sh
. config.sh

if [ $# -eq 0 ]; then

    DEFAULT_C1_BG=6 
    DEFAULT_C1_FG=1 
    DEFAULT_C2_BG=2 
    DEFAULT_C2_FG=4

    raw_c1_bg=""
    raw_c1_fg=""
    raw_c2_bg=""
    raw_c2_fg=""

    CONFIG_FILE="$(dirname "$0")/colors.conf"
    if [ -f "$CONFIG_FILE" ]; then
   
    source "$CONFIG_FILE"

    raw_c1_bg="${column1_background}"
    raw_c1_fg="${column1_font_color}"
    raw_c2_bg="${column2_background}"
    raw_c2_fg="${column2_font_color}"
    fi

    FINAL_C1_BG=${raw_c1_bg:-$DEFAULT_C1_BG}
    FINAL_C1_FG=${raw_c1_fg:-$DEFAULT_C1_FG}
    FINAL_C2_BG=${raw_c2_bg:-$DEFAULT_C2_BG}
    FINAL_C2_FG=${raw_c2_fg:-$DEFAULT_C2_FG}

    if [ "$FINAL_C1_BG" -eq "$FINAL_C1_FG" ]; then
    echo -e "\e[33mError: Background color and font color for Column 1 cannot be the same."
    echo -e "Please check your configuration file or default settings. (Background: $FINAL_C1_BG, Font: $FINAL_C1_FG)\e[0m"
    exit 1
    fi

    if [ "$FINAL_C2_BG" -eq "$FINAL_C2_FG" ]; then
    echo -e "\e[33mError: Background color and font color for Column 2 cannot be the same."
    echo -e "Please check your configuration file or default settings. (Background: $FINAL_C2_BG, Font: $FINAL_C2_FG)\e[0m"
    exit 1
    fi

    ANSI_C1_BG=$(get_background_ansi "$FINAL_C1_BG")
    ANSI_C1_FG=$(get_font_color_ansi "$FINAL_C1_FG")
    ANSI_C2_BG=$(get_background_ansi "$FINAL_C2_BG")
    ANSI_C2_FG=$(get_font_color_ansi "$FINAL_C2_FG")

    get_system_parameters "$ANSI_C1_BG" "$ANSI_C1_FG" "$ANSI_C2_BG" "$ANSI_C2_FG"

    echo ""

    print_scheme_line() {
    local label="$1" 
    local final_val="$2" 
    local raw_val_from_config="$3" 
    local default_val="$4"
    local display_val="" 
    local color_name=$(get_color_name "$final_val") 
    if [ -z "$raw_val_from_config" ]; then
        display_val="default ($color_name)"
    else
        display_val="$final_val ($color_name)"
    fi
    echo "$label = $display_val"
    }

    print_scheme_line "Column 1 background" "$FINAL_C1_BG" "$raw_c1_bg" "$DEFAULT_C1_BG"
    print_scheme_line "Column 1 font color" "$FINAL_C1_FG" "$raw_c1_fg" "$DEFAULT_C1_FG"
    print_scheme_line "Column 2 background" "$FINAL_C2_BG" "$raw_c2_bg" "$DEFAULT_C2_BG"
    print_scheme_line "Column 2 font color" "$FINAL_C2_FG" "$raw_c2_fg" "$DEFAULT_C2_FG"

    exit 0
else 
    echo -e "\e[33mU enter argument! 
This scripts run without argument pls don't write argument's and try again 😊\e[0m"
fi
