#!/bin/bash
convert_to_base5() {
    local dec=$1
    local base5=""

    if ((dec == 0)); then
        echo "Base 5 equivalent: 0"
        return
    fi

    while ((dec > 0)); do
        local remainder=$((dec % 5))
        base5="$remainder$base5"
        dec=$((dec / 5))
    done
    echo "Base 5 equivalent: $base5"
}
read -p "Enter a decimal number to convert to base 5: " number
convert_to_base5 $number

