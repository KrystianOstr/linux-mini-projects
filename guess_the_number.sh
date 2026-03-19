#!/bin/bash

secret_number=$(($RANDOM%100 + 1))
declare -i tries_left=5

check_the_guess() {
  if [[ "$1" -gt "$2" ]]; then
    printf "Twoja liczba jest WIĘKSZA niz SECRET NUMBER" 
    return 1
  elif [[ "$1" -lt "$2" ]]; then
    printf "Twoja liczba jest MNIEJSZA niz SECRET NUMBER" 
    return 1
  else
    printf "GRATULACJE! Poszukiwana liczba to: $2"
    return 0
  fi
}

check_lives_left() {
  tries_left=$(( tries_left - 1))

  if [[ $tries_left -eq 0 ]]; then
    printf "\n\nSkończyły Ci się życia."
    printf "\nTajemnicza liczba to $1"
    printf "\nPrzegrałeś"
    return 0
  fi

  printf "\nLiczba pozostałych prób: $tries_left\n"
  return 1
}


# echo $secret_number # for testing purpose

printf "\nPrób do wykorzystania: $tries_left\n"

while true; do
  printf "\nType a number from 1 to 100: "
  read -r user_guess

  check_the_guess "$user_guess" "$secret_number"
  guess_result=$?

  if [[ $guess_result -eq 0 ]]; then
    break
  fi

  check_lives_left "$secret_number"  
  lives_result=$?

  if [[ $lives_result -eq 0 ]]; then
    break
  fi

done

printf "\n\nZresetuj by zagrać ponownie\n"

exit 0