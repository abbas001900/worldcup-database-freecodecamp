#! /bin/bash

chmod +x scripts/queries.sh scripts/insert_data.sh

PSQL="psql --username=postgres --dbname=postgres -t --no-align -c"

# creation de la base de donnee
echo "Creation de la base de donnee"
sleep 5
$PSQL "DROP DATABASE IF EXISTS worldcup;"
$PSQL "CREATE DATABASE worldcup OWNER freecodecamp;"
echo -e "\nDatabase created"
sleep 2

# creation des tables avec freecodecamp
psql --username=freecodecamp --dbname=worldcup -f sql/sql_script.sql
echo -e "\nTables created"
sleep 2

# insertion des donnees
echo -e "\nDebut de l'insertion des donnees"
sleep 5
./scripts/insert_data.sh
echo -e "\ninsertion des donnees terminee"
sleep 2

# lancement requetes
echo -e "lancement des requetes"
sleep 5 
./scripts/queries.sh

