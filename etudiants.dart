//creation de la classe Etudiant
class Etudiant{

//les attributs de la classe cree

/*le late est utilise pour creer une variable qui aura obligatoirement une valeur
avant d etre utilise*/

//late String prenom;
//late String nom;
//late int matricule;
//late double _moyenne; 

/* le _ (undescore ou tire du(bas,du 8))au debut de la variable rend celle ci privee
                        prive veut dire que cet attribut est accessible seulement dans la classe et non 
                        en dehors de la classe */


/*
final String prenom;
final String nom;
final int matricule;
double _moyenne = 0; 
*/
// le final est pour que quand une variable recevra une valeur,cette valeur ne pourra plus etre modifiee
// une variable avec final est comme une variable constante


//declaration sans controles de base
String prenom;
String nom;
int matricule;
double _moyenne = 0;
double note;



//le constructeur argument positionnel(la position des arguments est importante)
// Etudiant(this.prenom, this.nom, this.matricule, this._moyenne);


//Constructeur argument nomme(les variables prives sont interdites)
//argument nomme : un argument dont on utilise le nom
Etudiant({

  required this.prenom,
  required this.nom,
  required this.matricule,
  required this.note,

//required est utilise pour les attributs obligatoires
});


//declarer un getter (2 syntaxes)
//( typevariable get NomVariableAattribuer(sans _) { retourVariable(avec le _ si prive)})
//double get moyenne => _moyenne | type get nom => variable
double get moyenne{
  return _moyenne;
}

//declarer un setter
// set NomMethode(Type NomVariable){
//    affectation ou controles ou conditions}

set moyenne(double x){
  if(x >= 0 && x <= 20){
    _moyenne = x;
  }
  else{
    print("la moyenne doit etre entre 0 et 20");
  }
}

@override //c est une methode heritee 
  String toString() {
    // TODO: implement toString
    return "Matricule : $matricule $prenom $nom $_moyenne de moyenne";//retourner une chaine de caractere comme resultat
  }

//une methode static est une methode appartenant a la classe et non a l objet
 static Etudiant fromMap(Map<String, dynamic> et){ //et est le nom de la variable
   //la methode fromMap prend en parametre un objet de type map
  return Etudiant(
    prenom: et["prenom"], 
    nom: et["nom"], 
    matricule: et["matricule"], 
    note: et["note"],
    );
  }

}