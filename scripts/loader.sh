#!/usr/bin/env bash

# Array of animation frames
FRAMES=("| " "/ " "- " "\\ ")

# Hide the cursor so the animation looks smooth
tput civis

# Reset cursor visibility when exiting (even on Ctrl+C)
trap 'tput cnorm; echo -e "\nAnimation stopped."; exit' INT TERM EXIT

echo -n "Processing data... "

# Loop the animation frames
for i in {1..30}; do
    for frame in "${FRAMES[@]}"; do
        printf "\rProcessing data... [%s]" "$frame"
        sleep 0.1
    done
done

echo -e "\rProcessing complete! [DONE]"
