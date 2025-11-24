/*
 * Nom fichier : pgcd.c
 * Auteur      : Chaya Aouate
 * Date        : 24/11/2025
 * Rôle        : Implémentation de la fonction pgcd.
 * Calcule le Plus Grand Commun Diviseur de deux entiers
 * en utilisant l'algorithme d'Euclide (méthode des soustractions).
 */

#include "pgcd.h" // Inclusion du header 

int pgcd(int a, int b){
    int t; // Variable temporaire pour l'échange

    // Boucle tant que a n'est pas nul
    while(a != 0){
        
        // On s'assure que a est toujours supérieur ou égal à b
        if (a < b){
            t = b;
            b = a;
            a = t;
        }
        
        // Soustraction : on réduit le plus grand nombre par le plus petit
        a -= b;
    }

    // À la fin de la boucle, b contient le PGCD
    return b;
}