#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=<database_name> -t --no-align -c"
MAIN_GAME(){
SECRET_NUMBER=$(($RANDOM%1000 + 1))
echo Guess the secret number between 1 and 1000:
read GUESSED_NUMBER
TURNS=1
while [[ $SECRET_NUMBER != $GUESSED_NUMBER ]]
do
    if [[ ! "$GUESSED_NUMBER" =~ ^[0-9]+$ ]]
      then
      echo "That is not an integer, guess again:"
      elif [[ $SECRET_NUMBER > $GUESSED_NUMBER ]]
      then
      echo "It's higher than that, guess again:"
      else
      echo "It's lower than that, guess again:"
    fi
  read GUESSED_NUMBER
  TURNS=$(($TURNS + 1))
done
echo $TURNS
}
MAIN_GAME