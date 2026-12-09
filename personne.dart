abstract class Personne { // classe abstraite

    final String prenom;
    final String nom;
    final int matricule;


//constructeur
Personne({
  required this.prenom,
  required this.nom,
  required this.matricule,
});

String getPrenom();
String getNom();

}