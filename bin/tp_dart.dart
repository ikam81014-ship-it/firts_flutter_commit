// On importe la bibliothèque dart:io
// Elle permet d'utiliser le clavier (stdin) et l'affichage spécial (stdout)
import 'dart:io';

// Fonction principale : c'est ici que le programme commence
void main() {
  // Affichage du menu
  print("1. Romain vers Arabe");
  print("2. Arabe vers Romain");

  // Demande à l'utilisateur de choisir une option
  stdout.write("Choisissez une option : ");

  // On lit la valeur tapée au clavier
  // readLineSync() lit une chaîne de caractères
  // int.parse() transforme cette chaîne en nombre entier
  int choix = int.parse(stdin.readLineSync()!);

  // Si l'utilisateur choisit 1
  if (choix == 1) {
    // On demande un chiffre romain
    stdout.write("Entrez un chiffre romain : ");

    // On lit le chiffre romain
    String romain = stdin.readLineSync()!;

    // On appelle la fonction qui convertit romain → arabe
    int resultat = romainVersArabe(romain);

    // On affiche le résultat
    print("Résultat : $resultat");

    // Si l'utilisateur choisit 2
  } else if (choix == 2) {
    // On demande un chiffre arabe
    stdout.write("Entrez un chiffre arabe : ");

    // On lit le nombre et on le transforme en entier
    int arabe = int.parse(stdin.readLineSync()!);

    // On appelle la fonction arabe → romain
    String resultat = arabeVersRomain(arabe);

    // On affiche le résultat
    print("Résultat : $resultat");
  } else {
    // Si l'utilisateur entre autre chose que 1 ou 2
    print("Option invalide.");
  }
}

// -------------------------------
// FONCTION ROMAIN → ARABE
// -------------------------------
int romainVersArabe(String romain) {
  // Map = structure clé/valeur
  // Chaque lettre romaine correspond à un nombre
  Map<String, int> valeurs = {
    'I': 1,
    'V': 5,
    'X': 10,
    'L': 50,
    'C': 100,
    'D': 500,
    'M': 1000,
  };

  // Variable pour stocker le résultat final
  int total = 0;

  // On parcourt chaque caractère du mot romain
  for (int i = 0; i < romain.length; i++) {
    // On récupère la valeur de la lettre actuelle
    int valeurActuelle = valeurs[romain[i]]!;

    // On vérifie si ce n'est pas la dernière lettre
    if (i + 1 < romain.length) {
      // On récupère la valeur de la lettre suivante
      int valeurSuivante = valeurs[romain[i + 1]]!;

      // Si la valeur actuelle est plus petite que la suivante
      // cela signifie qu'on doit soustraire (ex: IV = 5 - 1)
      if (valeurActuelle < valeurSuivante) {
        total -= valeurActuelle;
      } else {
        // Sinon on additionne
        total += valeurActuelle;
      }
    } else {
      // Si c'est la dernière lettre
      // on ajoute simplement sa valeur
      total += valeurActuelle;
    }
  }

  // On retourne le résultat final
  return total;
}

// -------------------------------
// FONCTION ARABE → ROMAIN
// -------------------------------
String arabeVersRomain(int nombre) {
  // Liste des valeurs possibles (du plus grand au plus petit)
  List<int> valeurs = [1000, 900, 500, 400, 100, 90, 50, 40, 10, 9, 5, 4, 1];

  // Liste des symboles correspondants
  List<String> symboles = [
    "M",
    "CM",
    "D",
    "CD",
    "C",
    "XC",
    "L",
    "XL",
    "X",
    "IX",
    "V",
    "IV",
    "I",
  ];

  // Variable qui va contenir le résultat final
  String resultat = "";

  // On parcourt toutes les valeurs
  for (int i = 0; i < valeurs.length; i++) {
    // Tant que le nombre est supérieur ou égal à la valeur
    while (nombre >= valeurs[i]) {
      // On ajoute le symbole correspondant
      resultat += symboles[i];

      // On enlève cette valeur du nombre
      nombre -= valeurs[i];
    }
  }

  // On retourne le chiffre romain obtenu
  return resultat;
}


// Vérification des répétitions (IIII interdit)

// Vérification des soustractions autorisées

// Vérification de l’ordre décroissant
