#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.
row=0
cat games.csv | while IFS=',' read year round winner opponent winner_goals opponent_goals
do
  if [[ $row -ne 0 ]]
  then
    # Retrieve the winner's id in the teams table
    winner_id=$($PSQL "SELECT team_id FROM teams WHERE name = '$winner'")
    # If nothing returned
    if [[ -z $winner_id ]]
    then
      # Insert the winner
      echo $($PSQL "INSERT INTO teams (name) VALUES ('$winner')")
      # And retrieve the new id
      winner_id=$($PSQL "SELECT team_id FROM teams WHERE name = '$winner'")
    fi

    # Retrieve the opponent's id in the teams table
    opponent_id=$($PSQL "SELECT team_id FROM teams WHERE name = '$opponent'")
    # If nothing returned
    if [[ -z $opponent_id ]]
    then
      # Insert the opponent
      echo $($PSQL "INSERT INTO teams (name) VALUES ('$opponent')")
      # And retrieve the new id
      opponent_id=$($PSQL "SELECT team_id FROM teams WHERE name = '$opponent'")
    fi

    echo $($PSQL "INSERT INTO games (year, round, winner_goals, opponent_goals, winner_id, opponent_id) VALUES ($year, '$round', $winner_goals, $opponent_goals, $winner_id, $opponent_id)")
  fi
  ((row++))
done