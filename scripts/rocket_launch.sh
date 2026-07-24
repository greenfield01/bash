#!/usr/bin/env bash

# Clear screen and hide cursor
clear
tput civis
trap 'tput cnorm; clear; exit' INT TERM EXIT

# Get terminal dimensions
TERM_ROWS=$(tput lines)
TERM_COLS=$(tput cols)

# Rocket ASCII art array
ROCKET=(
"   /\\   "
"  /  \\  "
" | == | "
" |    | "
" |    | "
" /____\\ "
"  /||\\  "
)

FIRE=(
"   ||   "
"  (  )  "
"   ||   "
)

# Launch loop (moves rocket from bottom to top)
START_ROW=$((TERM_ROWS - 10))

for ((row=START_ROW; row>=0; row--)); do
    clear
    
    # Draw Rocket
    current_row=$row
    for line in "${ROCKET[@]}"; do
        tput cup $current_row 15
        echo "$line"
        ((current_row++))
    done
    
    # Draw Animated Fire (Red Text)
    echo -e "\e[31m" # Switch to Red color
    for line in "${FIRE[@]}"; do
        tput cup $current_row 15
        echo "$line"
        ((current_row++))
    done
    echo -e "\e[0m"  # Reset color

    sleep 0.15
done

clear
echo "🚀 Rocket successfully launched into orbit!"
