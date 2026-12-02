#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"
if [[ -z $1 ]]
then
echo "Please provide an element as an argument."
else
  ELEMENT_DATA=$($PSQL "SELECT * FROM elements e LEFT JOIN properties p USING(atomic_number) WHERE name = '$1' OR symbol = '$1' OR atomic_number::text = '$1'")
  if [[ -z $ELEMENT_DATA ]]
  then
    echo "I could not find that element in the database."
  else
    echo $ELEMENT_DATA | while IFS="|" read atomic_number symbol name atomic_mass melting_point_celsius boiling_point_celsius type_id
    do
      type=$($PSQL "SELECT type FROM types WHERE type_id::text = '$type_id'")
      echo "The element with atomic number $atomic_number is $name ($symbol). It's a $type, with a mass of $atomic_mass amu. $name has a melting point of $melting_point_celsius celsius and a boiling point of $boiling_point_celsius celsius."
    done
  fi
fi