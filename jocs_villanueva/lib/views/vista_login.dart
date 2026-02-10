import 'package:jocs_villanueva/utils/AskData.dart';
import 'package:jocs_villanueva/utils/string_extensions.dart';

class VistaLogin {
  //menu
  void printMenu() {
    print("===JOCS DEL CALAMOT===");
    print("[E] Entrar (Log In)");
    print("[R] Registrar-se");
    print("[T] Tancar App");
  }

  //demano les dades del log in, comprobo el email amb la extension i si no es correcte torna null
  Map<String, String>? demanarDadesLogin() {
    String email = AskData.askString("introdueix el teu e-mail:");
    
    //utilitzo la extensió que he creat per comprobar l'email
    if (!email.isValidEmail()) {
      print("Error: El format de l'e-mail no és vàlid.");
      return null;
    }
    String pass = AskData.askString("Introdueix la teva contrasenya:");
    return {//afegeixo les dades al map i el retorno
      'email': email,
      'pass': pass
    };
  }

  //demano les dades pel registre, igual que abans tot lo de la extensio del email
  Map<String, String>? demanarDadesRegistre() {
    String email = AskData.askString("E-mail per al nou compte:");
    
    if (!email.isValidEmail()) {
      print("Error: L'e-mail ha de ser vàlid per registrar-se.");
      return null;
    }

    String nick = AskData.askString("Introdueix el nom d'usuari");
    String pass = AskData.askString("Introdueix la contrassenya: ");

    return {//afegeixo les dades al map i el retrorno
      'email': email,
      'nick': nick,
      'pass': pass
    };
  }
}