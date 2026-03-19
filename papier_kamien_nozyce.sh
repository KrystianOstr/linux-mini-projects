#!/bin/bash

echo "Podaj nazwę gracza: "
read -r user_name
# user_name="Krystian" # for testig

declare -i round_counter=1
declare -i user_score=0
declare -i ai_score=0

echo "${user_name}, witaj w grze Papier Kamien Nozyce"

print_options() {
  echo "1. Papier"
  echo "2. Kamien"
  echo "3. Nozyce"
  echo "0. Zakończ grę"
  printf "\nWybierz jedna z opcji by grać: "
}

print_ai_choice() {
    case "$1" in
    1)
    echo "Wybór gracza AI: papier"
    ;;
    2)
    echo "Wybór gracza AI: kamien"
    ;;
    3)
    echo "Wybór gracza AI: nozyce"
    ;;
  esac
}

checking_winning_condition() {
  if [[ "$1" == "$2" ]]; then
    echo "Remis!"
  elif [[ ("$1" == 1 && "$2" == 2) || ("$1" == 2 && "$2" == 3) || ("$1" == 3 && "$2" == 1) ]]; then
    echo "Gracz ${user_name} zdobywa punkt!"
    user_score=$((user_score + 1))
  else
    echo "Gracz AI zdobywa punkt!"
    ai_score=$((ai_score + 1))
  fi
}

print_scores() {
  printf "\nRunda: $1\n"
  printf "\nAktualny wynik:"
  printf "\n${2} ${3} VS ${4} AI\n\n"
}

print_final_scores() {
  printf "\nKoniec gry."
  printf "\nRozegrałeś: ${1} rund"
  printf "\nKońcowy wynik:"
  printf "\n${2} ${3} VS ${4} AI\n\n"
}


#FLOW
while true; do

  print_options

  read -r user_choice

  case "$user_choice" in
    0)
    break
    ;;
    1)
    echo "Wybór gracza ${user_name}: papier"
    ;;
    2)
    echo "Wybór gracza ${user_name}: kamien"
    ;;
    3)
    echo "Wybór gracza ${user_name}: nozyce"
    ;;
    *)
    echo "Wybierz poprawną opcję: 0, 1, 2 albo 3"
    continue
    ;;
  esac

  ai_choice=$(($RANDOM%3 + 1))

  print_ai_choice "$ai_choice"

  checking_winning_condition "$user_choice" "$ai_choice"


  print_scores "$round_counter" "$user_name" "$user_score" "$ai_score"
  round_counter=$((round_counter + 1))

done

print_final_scores "$round_counter" "$user_name" "$user_score" "$ai_score"

