#!/bin/bash

position=50
count=0

while IFS= read -r line; do
    # Remove any trailing carriage returns (Windows line endings)
    line=$(echo "$line" | tr -d '\r')
    
    direction=${line:0:1}
    distance=${line:1}
    
    # Skip empty lines
    if [ -z "$distance" ]; then
        continue
    fi
    
    if [ "$direction" = "L" ]; then
        position=$(( (position - distance + 100) % 100 ))
    else
        position=$(( (position + distance) % 100 ))
    fi
    
    if [ $position -eq 0 ]; then
        count=$((count + 1))
    fi
done < ../data/input.txt

echo $count
