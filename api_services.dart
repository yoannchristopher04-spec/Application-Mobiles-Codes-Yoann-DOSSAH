import 'package:http/http.dart' as http;

class ApiServices {

  static dynamic getData(String url) async{     //asynch indique qu une methode est insychrone
  try{
    var response = await http.get(Uri.parse(url)); // await met en pose l execution d une fonction jusqu a ce qu une operation asynchrone soit terminee

    if(response.statusCode == 200){
      var value = jsonDecode(response.body); //Autre variante : json.decode()
      return value;
    }else{
      throw("code : ${response.statusCode} Raison ${response.reasonPhrase}");
      //statuscode permet de voir le statut
      //reasonPhrase donne la raison pourlaquelle le probleme est survenu
    }

  } catch(e,stackTrace) {                                     //l url est l url de l API
    print("$e $stackTrace"); //e donne l erreur et stackTrace donne plus de details

  }

  }
}
//dans dart, si il y a une classe definie sans constructeurs ,un construteur par defaut sera appele ssans arguments