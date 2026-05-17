#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

INPUT=$1

if [[ -z $INPUT ]]
then
  echo "Please provide an element as an argument."
  exit 0
fi

if [[ ! $INPUT =~ ^[0-9]+$ ]]; then
  RESULT=$($PSQL "SELECT atomic_number, name, symbol, atomic_mass, melting_point_celsius, boiling_point_celsius, types.type FROM elements JOIN properties USING(atomic_number) JOIN types USING(type_id) WHERE symbol='$INPUT' OR name='$INPUT' LIMIT 1;")
else
  RESULT=$($PSQL "SELECT atomic_number, name, symbol, atomic_mass, melting_point_celsius, boiling_point_celsius, types.type FROM elements JOIN properties USING(atomic_number) JOIN types USING(type_id) WHERE atomic_number=$INPUT LIMIT 1;")
fi

if [[ -z $RESULT ]]
then
  echo "I could not find that element in the database."
else
  IFS="|" read -r ATOMIC NAME SYMBOL MASS MELTING BOILING TYPE <<< "$RESULT"

  echo "The element with atomic number $ATOMIC is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
fi
