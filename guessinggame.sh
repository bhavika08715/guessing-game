#!/usr/bin/env bash

# guessinggame.sh
# Ask the user to guess how many files are in the current directory.

NUM_FILES=$(ls -1 | wc -l)
NUM_FILES=$((NUM_FILES + 0))

prompt_guess() {
    echo -n "How many files are in the current directory? Please enter your guess: "
    read -r GUESS
}

is_integer() {
    case "$1" in
        ''|*[!0-9]*)
            return 1 ;;
        *)
            return 0 ;;
    esac
}

echo "Welcome to the guessing game!"
prompt_guess

while :; do
    if ! is_integer "$GUESS"; then
        echo "That's not a valid non-negative integer. Try again."
    else
        if [ "$GUESS" -lt "$NUM_FILES" ]; then
            echo "Too low — try again."
        elif [ "$GUESS" -gt "$NUM_FILES" ]; then
            echo "Too high — try again."
        else
            echo "Congratulations — you guessed correctly! There are $NUM_FILES files."
            break
        fi
    fi
    prompt_guess
done
