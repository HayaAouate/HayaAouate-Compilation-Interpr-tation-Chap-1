/*
 * Nom fichier : main.c
 * Auteur      : Chaya Aouate
 * Date        : 24/11/2025
 * Rôle        : Programme principal. Récupère deux nombres en arguments
 * et affiche leur PGCD sur la sortie standard.
 * Usage       : ./stat.out N M
 * Compilation : gcc -march=i386 -m32 main.c pgcd.c -o dyn.out
 */
# include <stdio.h>
# include <stdlib.h>
# include "pgcd.h"

int main(int ac, char * av[]){
        // Vérification de la présence des deux arguments (N et M)
        if (ac < 3){
                fprintf(stderr, "usage: %s N M\n", av[0]);
                return 1;
         }
     // Conversion des arguments (chaînes vers entiers) et appel de la fonction pgcd
    // Affichage du résultat sur la sortie standard
        printf("%d\n", pgcd(atoi(av[1]), atoi(av[2])));
        return 0;
}