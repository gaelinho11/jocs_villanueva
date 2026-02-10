import 'package:jocs_villanueva/utils/AskData.dart';
import 'package:jocs_villanueva/models/usuari.dart';

class VistaUsuari {
  //imprimeixo el menu
  void printMenu(Usuari usuari) {
    print("--- MENU D'USUARI: ${usuari.nick.toUpperCase()} ---");
    print("[J] Jugar");
    print("[B] Llistar jocs de la Botiga");
    print("[C] Comprar un joc");
    print("[L] Llogar un joc");
    print("[P] Provar un joc");
    print("[D] Donar un joc");
    print("[A] Llistar Amics");
    print("[F] Fer nou amic");
    print("[E] Enrera (Logout)");
    print("[T] Tancar App");
  }

  // amb aquest metode demano el codi del joc, l'utilitzare per jugar, comprar etc
  String demanarCodiJoc() {
    return AskData.askString("Introdueix el codi del joc:").toLowerCase().trim();
  }

  // amb aquest metode demano l'email d'un altre usuari per donar jocs
  String demanarEmail() {
    return AskData.askString("email de l'usuari?").toLowerCase().trim();
  }

  // metode per filtrar a la botiga
  String demanarEstilFiltre() {
    print("Estils disponibles: shooter, plataformes, cartes, simulació o 'tots'");
    return AskData.askString("quin estil vols?").toLowerCase().trim();
  }
}