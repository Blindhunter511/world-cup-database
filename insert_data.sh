#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.
cat games.csv | while IFS="," read  YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  if [[ $WINNER != 'winner' ]]
  then
    GET_WINNER_TEAM_ID_RESULT=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")
    if [[ -z $GET_WINNER_TEAM_ID_RESULT ]]
    then 
      INSERT_DATA=$($PSQL "INSERT INTO teams(name) VALUES('$WINNER')")
      GET_WINNER_TEAM_ID_RESULT=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")
    fi
    GET_OPPONENT_TEAM_ID_RESULT=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")
    if [[ -z $GET_OPPONENT_TEAM_ID_RESULT ]]
    then
      INSERT_DATA=$($PSQL "INSERT INTO teams(name) VALUES('$OPPONENT')")
      GET_OPPONENT_TEAM_ID_RESULT=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")
    fi
    INSERT_INTO_GAMES=$($PSQL "INSERT INTO games(year,round,winner_id,opponent_id,winner_goals,opponent_goals) VALUES($YEAR,'$ROUND',$GET_WINNER_TEAM_ID_RESULT,$GET_OPPONENT_TEAM_ID_RESULT,$WINNER_GOALS,$OPPONENT_GOALS)")
  fi
done