#!/bin/bash
# Day 1: Secret Entrance - Part Two
# Counts how many times the dial points at 0 during rotations (method 0x434C49434B).

# Count how many times the dial points at 0 during a rotation
count_zero_crossings() {
    local position=$1
    local direction=$2
    local distance=$3
    local zero_count=0
    
    if [ "$direction" = "L" ]; then
        # Rotating left (decreasing numbers)
        for ((i=0; i<distance; i++)); do
            position=$(( (position - 1 + 100) % 100 ))
            if [ $position -eq 0 ]; then
                ((zero_count++))
            fi
        done
    else # direction == 'R'
        # Rotating right (increasing numbers)
        for ((i=0; i<distance; i++)); do
            position=$(( (position + 1) % 100 ))
            if [ $position -eq 0 ]; then
                ((zero_count++))
            fi
        done
    fi
    
    echo "$position $zero_count"
}

# Solve part 2 of the secret entrance puzzle
solve_part2() {
    local filename=${1:-"../data/input.txt"}
    local position=50  # Starting position
    local total_zeros=0
    
    while IFS= read -r line; do
        # Skip empty lines
        [ -z "$line" ] && continue
        
        local direction="${line:0:1}"
        local distance="${line:1}"
        
        read position zeros < <(count_zero_crossings $position $direction $distance)
        total_zeros=$((total_zeros + zeros))
    done < "$filename"
    
    echo "$total_zeros"
}

# Main execution
if [ "${BASH_SOURCE[0]}" = "${0}" ]; then
    result=$(solve_part2)
    echo "Password (Part 2): $result"
fi
