#!/bin/bash
# guessinggame.sh : devinez le nombre de fichiers du répertoire actuel

# Compte les fichiers (hors sous-répertoires) du répertoire actuel
compter_fichiers() {
    find . -maxdepth 1 -type f | wc -l
}

# Vérifie que la saisie est un entier positif
est_nombre() {
    [[ "$1" =~ ^[0-9]+$ ]]
}

nombre_fichiers=$(compter_fichiers)

echo "Bienvenue dans le jeu de devinettes !"
echo "Combien de fichiers se trouvent dans le répertoire actuel ?"
echo -n "Entrez votre estimation : "

while true
do

read reponse 

    if ! est_nombre "$reponse"
    then
        echo "Veuillez entrer un nombre entier valide."
        echo -n "Essayez à nouveau : "
    elif [[ $reponse -lt $nombre_fichiers ]]
    then
        echo "Trop bas !"
        echo -n "Essayez à nouveau : "
    elif [[ $reponse -gt $nombre_fichiers ]]
    then
        echo "Trop haut !"
        echo -n "Essayez à nouveau : "
    else
        echo "Félicitations ! Vous avez deviné juste : il y a $nombre_fichiers fichiers."
        break
    fi
done

echo "Merci d'avoir joué. À bientôt !"
