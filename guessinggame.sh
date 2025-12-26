#!/usr/bin/env bash

count_files() {
  ls -1 | wc -l
}

file_count=$(count_files)

echo "How many files are in the current directory?"

while true; do
  read -p "Enter your guess: " guess
  if [[ $guess -lt $file_count ]]; then
    echo "Too low."
  elif [[ $guess -gt $file_count ]]; then
    echo "Too high."
  else
    echo "Congratulations! You guessed correctly."
    break
  fi
done
