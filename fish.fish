#!/usr/bin/env fish
# A practice script for learning Fish shell
# Run: fish fish_practice.fish

# --- BASICS ---
echo "--- FISH BASICS ---"
printf "Current directory: %s\n" (pwd)
echo

# Listing files
echo "Listing files:"
ls -la
echo

# --- VARIABLES ---
echo "--- VARIABLES ---"
set name "Wealth"
echo "Your name is: $name"
echo

# --- ARRAYS ---
echo "--- ARRAYS ---"
set colors red blue green yellow
echo "Colors: $colors"
echo "Second item: $colors[2]"
echo

# --- LOOPS ---
echo "--- LOOPS ---"
for c in $colors
    echo "Color: $c"
end
echo

# --- FUNCTIONS ---
echo "--- FUNCTIONS ---"
function greet
    echo "Yo $argv, welcome to Fish shell!"
end

greet "Wealth"
echo

# --- CONDITIONALS ---
echo "--- CONDITIONALS ---"
set age 20
if test $age -ge 18
    echo "You're grown. You can run this script" 
else
    echo "You're too young for this level of shell wizardry"
end
echo

# --- COMMAND SUBSTITUTION ---
echo "--- COMMAND SUBSTITUTION ---"
set today (date "+%A")
echo "Today is: $today"
echo

# --- SWITCH CASE ---
echo "--- SWITCH/CASE ---"
set animal "cat"
switch $animal
    case cat
        echo "Meow gang 🐱"
    case dog
        echo "Dog squad 🐶"
    case '*'
        echo "Unknown animal vibes"
end
echo

# --- USER INPUT ---
echo "--- USER INPUT ---"
read -P "Enter your favorite language: " lang
echo "You picked: $lang"
echo

# --- END ---
echo "All done! Fish script executed successfully."
