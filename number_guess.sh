#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -q -c"

# generate random number
SECRET_NUMBER=$(( (RANDOM % 1000) +1 ))

# ask user for username
echo "Enter your username:"

# read user input
read USER_INPUT

# check if user already exists
USERNAME="$($PSQL "SELECT username FROM users WHERE username = '$USER_INPUT'" | xargs)"
GAMES_PLAYED=$($PSQL "SELECT games_played FROM users WHERE username = '$USER_INPUT'" | xargs)
BEST_GAME=$($PSQL "SELECT best_game FROM users WHERE username = '$USER_INPUT'"| xargs)

# if user is not in database
if [[ -z $USERNAME ]]
then
  # insert user into database
  INSERT_USER_NAME=$($PSQL "INSERT INTO users(username) VALUES ('$USER_INPUT')")
  echo "Welcome, $USER_INPUT! It looks like this is your first time here."
# if user is in the database
else
  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

# guess number between 1-1000
echo "Guess the secret number between 1 and 1000:"
read NUMBER_GUESSED

#start number of guesses counter
NUMBER_OF_GUESSES=1

while [[ $NUMBER_GUESSED != $SECRET_NUMBER ]]
do
  
  if [[ ! $NUMBER_GUESSED =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
  else

    # if user input is lower than secret number
    if [[ $NUMBER_GUESSED -gt $SECRET_NUMBER ]]
    then
      echo "It's lower than that, guess again:"
      ((NUMBER_OF_GUESSES++))

    # if user input is higher than secret number
    elif [[ $NUMBER_GUESSED -lt $SECRET_NUMBER ]]
    then
      echo "It's higher than that, guess again:"
      ((NUMBER_OF_GUESSES++))
    else
      break
    fi
  fi
  read NUMBER_GUESSED
done

# CHECK IF NUMBER OF GUESSES IS LOWER THAN BEST GAME AND UPDATE IF IT IS


if [[ $NUMBER_GUESSED == $SECRET_NUMBER ]]
then
  
  UPDATE_GAMES_PLAYED=$($PSQL "UPDATE users SET games_played = games_played +1 WHERE username = '$USER_INPUT'")
  
  if [[ -z $BEST_GAME || $NUMBER_OF_GUESSES -lt $BEST_GAME ]]
  then
    UPDATE_BEST_GAME=$($PSQL "UPDATE users SET best_game = $NUMBER_OF_GUESSES WHERE username = '$USER_INPUT'")
  fi
  
  echo "You guessed it in $NUMBER_OF_GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"

fi