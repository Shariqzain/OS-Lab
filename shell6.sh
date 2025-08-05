#!/bin/bash
convert_to_decimal() {
    local base5_num=$1
    local dec=0
    local power=0

    for ((i=${#base5_num}-1; i>=0; i--)); do
        local digit=${base5_num:i:1}
        local place_value=1
        
        for ((j=0; j<power; j++)); do
            place_value=$((place_value * 5))
        done

        dec=$((dec + digit * place_value))
        power=$((power + 1))
    done
    echo "Decimal equivalent: $dec"
}
read -p "Enter a base 5 number to convert to decimal: " number
convert_to_decimal $number

