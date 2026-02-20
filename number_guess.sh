#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

number_guess() {
  echo "Enter your username:"
  read USERNAME

  # Check if user exists
  USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME'")

  if [[ -z $USER_ID ]]
  then
    # NEW USER
    $PSQL "INSERT INTO users(username) VALUES('$USERNAME')" > /dev/null
    USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME'")
    echo "Welcome, $USERNAME! It looks like this is your first time here."
  else
    # RETURNING USER
    USER_STATS=$($PSQL "SELECT COUNT(*), COALESCE(MIN(number_of_guesses), 0) FROM games WHERE user_id=$USER_ID")
    GAMES_PLAYED=$(echo "$USER_STATS" | cut -d '|' -f1 | xargs)
    BEST_GAME=$(echo "$USER_STATS" | cut -d '|' -f2 | xargs)
    echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
  fi

  # Start game
  echo "Guess the secret number between 1 and 1000:"
  SECRET=$(( 1 + RANDOM % 1000 ))
  NUMBER_OF_GUESSES=0

  while true
  do
    read GUESS

    if [[ ! $GUESS =~ ^[0-9]+$ ]]
    then
      echo "That is not an integer, guess again:"
      continue
    fi

    ((NUMBER_OF_GUESSES++))

    if [[ $GUESS -gt $SECRET ]]
    then
      echo "It's lower than that, guess again:"
    elif [[ $GUESS -lt $SECRET ]]
    then
      echo "It's higher than that, guess again:"
    else
      echo "You guessed it in $NUMBER_OF_GUESSES tries. The secret number was $SECRET. Nice job!"
      $PSQL "INSERT INTO games(user_id, number_of_guesses) VALUES($USER_ID, $NUMBER_OF_GUESSES)" > /dev/null
      break
    fi
  done
}

number_guess