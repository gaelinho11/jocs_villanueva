import 'package:jocs_villanueva/models/videojoc.dart';
import 'package:jocs_villanueva/utils/askData.dart';

class VistaJoc {
  //mostro el menu
  void printMenu(Videojoc joc) {
    print("ESTAS JUGANT A: ${joc.nom.toUpperCase()}");
    
    // mostro el repte
    joc.printRepteDia();
    print("[H] Highscores");
    print("[P] Puntuació (Nova Partida)");
    print("[E] Enrera");
    print("[T] Tancar App");
  }

  // demano la puntuacio de la partida
  String demanarPuntuacio() {
    return AskData.askString("Introdueix la puntuació de la partida:");
  }
}