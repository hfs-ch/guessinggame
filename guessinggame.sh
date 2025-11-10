#!/usr/bin/env bash
# guessinggame.sh
# Programme où l'utilisateur doit deviner le nombre de fichiers dans le répertoire courant

# Fonction pour demander la devinette à l'utilisateur
guess_number() {
    echo "Combien de fichiers se trouvent dans le répertoire actuel ?"
    read user_guess
}

# Nombre réel de fichiers
num_files=$(ls -1 | wc -l)

# Variable pour suivre si l'utilisateur a deviné correctement
correct=false

# Boucle principale
while [ "$correct" = false ]; do
    guess_number

    # Vérifier si l'utilisateur a entré un nombre
    if ! [[ "$user_guess" =~ ^[0-9]+$ ]]; then
        echo "Veuillez entrer un nombre valide."
        continue
    fi

    # Comparaison de la devinette avec le nombre réel
    if [ "$user_guess" -lt "$num_files" ]; then
        echo "Votre estimation est trop basse."
    elif [ "$user_guess" -gt "$num_files" ]; then
        echo "Votre estimation est trop haute."
    else
        echo "Félicitations ! Vous avez deviné correctement."
        correct=true
    fi
done
