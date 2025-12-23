#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table --no-align --tuples-only -c"

if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit
fi

# Determine whether input is a number or string
if [[ $1 =~ ^[0-9]+$ ]]
then
  CONDITION="atomic_number = $1"
else
  CONDITION="symbol = '$1' OR name = '$1'"
fi

ELEMENT=$($PSQL "
SELECT atomic_number, name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius
FROM elements
JOIN properties USING(atomic_number)
JOIN types USING(type_id)
WHERE $CONDITION;
")

if [[ -z $ELEMENT ]]
then
  echo "I could not find that element in the database."
  exit
fi

# Print in FCC required format
echo "$ELEMENT" | while IFS="|" read NUM NAME SY TYPE MASS MP BP
do
  echo "The element with atomic number $NUM is $NAME ($SY). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MP celsius and a boiling point of $BP celsius."
done
# Database connection script
# Lookup element function
# Fix output formatting
# Final refactor for FCC test
