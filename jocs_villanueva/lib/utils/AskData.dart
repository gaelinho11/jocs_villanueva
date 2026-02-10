import 'dart:io'; //importo la llibreria de input i output 

class AskData {
  //metode per recollir el text del terminal
  static String askString(String pregunta) {
    print(pregunta);
    // amb stdin.readLineSync() recullo el que escriu l'usuari
    return stdin.readLineSync() ?? ""; // poso el ?? perque si es null em torni un string buit
  }

  //el mateix metode pero per demanar numeros
  static int? askInt(String pregunta) {
    print(pregunta);
    String input = stdin.readLineSync() ?? "";
    //amb tryParse evito un error si no es un numero, retorna null
    return int.tryParse(input);
  }
}