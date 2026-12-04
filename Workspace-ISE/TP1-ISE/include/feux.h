/*
 * feux.h
 *
 *  Created on: 17 sept. 2008
 *      Author: grolleau
 */

#ifndef FEUX_H_
#define FEUX_H_

void InitialiseFeux();
/* Initialise la carte d'acquisition, à appeler avant tout appel aux autres fonctions */

unsigned char LireBoutons();
/* Renvoie l'état des boutons poussoir sous forme d'un octet
 * Nécessite: carte d'acquisition initialisée préalablement
 */

void EcrireFeux(unsigned short valeur);
/* Modifie l'état du port de 16 bits en sortie
 * Nécessite: carte d'acquisition initialisée préalablement
 * Entrée : valeur binaire à appliquer sur le port 16 bits des feux
 */

void FinFeux();
/* Libère la carte d'acuiqition
 * Nécessite: carte d'acquisition initialisée préalablement
 */


#endif /* FEUX_H_ */
