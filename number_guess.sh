#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"
echo Enter your username:
read USERNAME
GAMES_PLAYED="$($PSQL "SELECT games_played FROM profiles WHERE username='$USERNAME'")"
if [[ -z $GAMES_PLAYED ]]
then
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  PROFILE_STATUS="$($PSQL "INSERT INTO profiles(username,games_played,best_score) VALUES('$USERNAME',0,0)")"
  GAMES_PLAYED=0
  BEST_SCORE=0
else
 BEST_SCORE="$($PSQL "SELECT best_score FROM profiles WHERE username='$USERNAME'")"
  echo Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_SCORE guesses.
fi
MAIN_GAME(){
SECRET_NUMBER=$(($RANDOM%1000 + 1))
echo Guess the secret number between 1 and 1000:
read GUESSED_NUMBER
TURNS=1
while [[ $SECRET_NUMBER != $GUESSED_NUMBER ]]
do
    while [[ ! "$GUESSED_NUMBER" =~ ^[0-9]+$ ]]
      do
      echo "That is not an integer, guess again:"
      read GUESSED_NUMBER
      done
    if [[ $SECRET_NUMBER -gt $GUESSED_NUMBER ]]
      then
      echo "It's higher than that, guess again:"
      else
      echo "It's lower than that, guess again:"
    fi
    read GUESSED_NUMBER
  TURNS=$(($TURNS + 1))
done
echo "You guessed it in $TURNS tries. The secret number was $SECRET_NUMBER. Nice job!"
if [[ BEST_SCORE -eq 0 || $TURNS -lt $BEST_SCORE ]]
then
 BEST_SCORE=$TURNS
fi
PROFILE_UPDATE_STATUS="$($PSQL "UPDATE profiles SET games_played=$GAMES_PLAYED+1,best_score=$BEST_SCORE WHERE username='$USERNAME'")"
}
MAIN_GAME