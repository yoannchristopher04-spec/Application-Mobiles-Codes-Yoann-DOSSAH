import 'package:app1/models/enseignant.dart';
import 'package:app1/models/etudiants.dart';
import 'package:app1/models/services/api_services.dart';

//fonction principale permettqnt de lancer l application
Future<void> main() async {
print("Salut tout le monde");


//instancier un objet(Classe_objet(Etudiant) nom_objet(e) = Classe_objet(1er argument, 2eme argument,..., dernier argument);)
//Etudiant e = Etudiant("Ibrahima", "Gueye", 2044, 18.4);

Etudiant e = Etudiant(matricule: 300, prenom: "Ibrahima", note: 18.4, nom: "Gueye");/*Ici la position n a pas d importance
                                                                                  ,on fait juste appel au nom de la variable */



//les print() servent a afficher les informations lors de l execution du programme
print(e.prenom); //le prenom de l etudiant e
print(e.nom); //le nom de l etudiant e
print(e.matricule); //le matricule de l etudiant e
print(e.moyenne);

print("-" * 100); //juste un separateur

print("${e.prenom} ${e.nom} ${e.matricule} ${e.moyenne}");
 // le ${NomVariable} sert à afficher la valeur de la variable depuis à un objet dans une chaine de caractere
// les accolades {} sont pour les valeurs d attribut d objst, les expressions et les calculs


//pour une variable simple c est sans accolades : $NomVariable
const annee = 2026; 
print("L annee est : $annee");
//la commande const permet de declarer directement une constante avec sa valeur,ce qui la differencie de final


print("-" * 100);//afficher 100 foi le *

e.moyenne = 18.4;
print(e.moyenne);

print(e.toString());//Methode toString renvoie une chaine de caracteres d un objet ou d une valeur

print("-" * 100);
print(e);/*en ayant plusieurs methodes dans la classe avec toString,en essayant d appeler l objet
              il va appeler la methode toString et laisser les autres(il faut les appeler dans ce cas)*/


//l objet cree avec Map est une collection de paires cle-valeur avec chaque cle unique et les valeurs pouvant etre repetees
Map<String, dynamic> etudiant = {
"prenom": "Abdoul Razak",
"nom": "ISSAKA",
"matricule": 5600,
"moyenne": 18,
"note":18.75,
};
//en dart le type dynamic est le type d une variable qui n a pas de type precis,elle peut etre de tout type



//acceder aux elements du map en dart: print(nomobjet["nomcle"])

print("-" * 100);
print("affichage du map");

print(etudiant["prenom"]);
print(etudiant["nom"]);
print(etudiant["matricule"]);
print(etudiant["moyenne"]);
print(etudiant["note"]);


Etudiant e2 = Etudiant(
  matricule: etudiant["matricule"],
  prenom: etudiant["prenom"],
  note: etudiant["note"],
  nom: etudiant["nom"],
  );


print("-" * 100);
print("la methode FROM MAP");

Etudiant e3 = Etudiant.fromMap(etudiant);   

e3.moyenne =19;

print(e3.toString());                                                 //Etudiant.fromMap()
//pour acceder à une methode static il faut faire NomClasse.NomMethode


//creer un tableau ou liste d etudiants
List<Map<String, dynamic>> etudiants = [ //une liste de Map<String, dynamic>
{
"prenom": "Abdoul Razak",
"nom": "ISSAKA",
"matricule": 5600,
"moyenne": 18,
"note":18.75,
},
{
"prenom": "Fatima",
"nom": "Diagne",
"matricule": 9000,
"moyenne": 19,
"note":17.75,
},
];


print("|" * 100);

print("UTILISATION DE FOR EACH");


etudiants.forEach((e){
  print(Etudiant.fromMap(e).toString());
});


print("|" * 100);


print("UTILISATION DE FOR IN");

//var permet de declarer une variable sans specifier son type donc une variable dynamique
for (var e in etudiants){
  print(Etudiant.fromMap(e).toString());
}

print("|-" * 100);

final result = await ApiServices.getData("https://jsonplaceholder.typicode.com/users");

List<Map<String, dynamic>> value = List<Map<String, dynamic>>.from(result);


for(var e in value){
  print("${e["name"]}  ${e["username"]}  ${e["email"]}");
}




Enseignant en = Enseignant(
prenom:"Moustapha", 
nom:"DER", 
matricule:3900, 
matiere: "IA"
);

print("|-" * 100);
print("${en.nom} ${en.prenom} ${en.matricule} ${en.matiere}");


}

