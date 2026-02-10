import 'dart:io';

import 'package:jocs_villanueva/models/usuari.dart';
import 'package:jocs_villanueva/models/videojoc.dart';
import 'package:jocs_villanueva/views/vista_login.dart';
import 'package:jocs_villanueva/utils/AskData.dart';
import 'package:jocs_villanueva/views/vista_usuari.dart';
import 'package:jocs_villanueva/models/llicencia.dart';
import 'package:jocs_villanueva/views/vista_joc.dart';

class AppController {
  // guardo les dades a llistes, perque no tinc persistència
  final List<Usuari> _usuaris = [];
  final List<Videojoc> _botigaJocs = [];
  
  // guardo l'usuari que esta utilitzant l'app
  Usuari? _usuariActiu;

  // instancio les vistes
  final VistaLogin _vistaLogin = VistaLogin();

  // metode que inicia la aplicacio
  void iniciar() {
    _carregarJocs();
    bool sortir = false;

    // while login
    while (!sortir) {
      _vistaLogin.printMenu();
      String opcio = AskData.askString("escull una opció:");

      switch (opcio.toUpperCase()) {
        case 'E'://login
          var dades = _vistaLogin.demanarDadesLogin();
          if (dades != null) {
            //poso ! per garantir que es un string, aj qu ese que ve del meu metode que torna un string
            String correu = dades['email']!;//trec les dades del que m'ha retornat la vista
            String contrasenya = dades['pass']!;
            if(ferLogin(correu, contrasenya)){//executo el metode que realitza el login
              _menuUsuari();
            }
          }
          break;

        case 'R'://registre
          var dades = _vistaLogin.demanarDadesRegistre();
          if (dades != null) {
            //el mateix que amb el login
            String correu = dades['email']!;//trec les dades del que m'ha retornat la vista
            String nick = dades['nick']!;
            String contrasenya = dades['pass']!;
            registrarUsuari(correu, nick, contrasenya);
          }
          break;

        case 'T'://sortir
          print("sortint...");
          sortir = true;
          break;

        default:
          print("la opcio ha de ser: E/R/T");
      }
    
      }
  }

  // registre d'usuari amb gestoi d'errors
  void registrarUsuari(String email, String nick, String pass) {
    // reviso si el email ja existeix
    // amb any() que retorna la llista, evito haber de fer un for 
    //amb "u" que representa cada usuari de la llista que estic recorrent, comprovo si el email ja existeix
    bool existeix = _usuaris.any((u) => u.email == email);
    
    if (existeix) {// si no existeix registro l'usuari a la llista
      print("Error: Aquest e-mail ja està registrat.");
    } else {
      _usuaris.add(Usuari(email, nick, pass));
      print("Usuari registrat correctament! Benvingut, $nick.");
    }
  }

  // login amb gestio d'errors
  bool ferLogin(String email, String pass) {
    try {
      // busco l'usuari per email i contrassenya
      //fistWhere() es semblant al al any, pero aquest retorna el primer objecte que compleixi la condicio
      final usuari = _usuaris.firstWhere(
        (u) => u.email == email && u.password == pass
      );
      _usuariActiu = usuari;// si el trobo l'activo com a usuari actiu
      print("Login correcte. Hola, ${_usuariActiu!.nick}!");
      return true;
    } catch (e) {
      print("Error: Credencials incorrectes.");
      return false;
    }
  }
  //amb aquest metode carrego algunes dades de prova amb diferents jocs
  void _carregarJocs() {
    // afegeixo un joc de punts amb les seves dades
    _botigaJocs.add(JocPunts("Super Mario Bross", "mario", "plataformes", 59.99, 5.0));

    // afegeixo un joc spreedrun amb les seves dades
    _botigaJocs.add(JocSpeedRun("Sonic", "sonic", "plataformes", 39.99, 3.0));

    // afegeixo un shooter per tenir un de cada
    _botigaJocs.add(JocPunts("Valorant", "valo", "shooter", 10.00, 2.0
    ));
    
  }
  //creo el metode que cridare quan es faci login
  void _menuUsuari() {
    bool enrera = false;
    final VistaUsuari vistaU = VistaUsuari();

    // menu del usuari
    while (!enrera) {
      // print del menu passant-li el usuari actiu
      vistaU.printMenu(_usuariActiu!); 
      String opcio = AskData.askString("que vols fer").toUpperCase().trim();

      switch (opcio) {
        case 'J':
          _jugar(vistaU);
          break;
        case 'B':
          _llistarBotiga(vistaU);
          break;
        case 'C':
          _comprarJoc(vistaU);
          break;
        case 'L':
          _llogarJoc(vistaU);
          break;
        case 'P':
          _provarJoc(vistaU);
          break;
        case 'D': 
          _donarJoc(vistaU);
          break;
        case 'A':
          _llistarAmics();
          break;
        case 'F':
          _ferNouAmic(vistaU);
        break;
        case 'E':
          print("Fent logout de ${_usuariActiu!.nick}...");
          _usuariActiu = null;
          enrera = true;
          break;
        case 'T':
          print("tancant l'aplicacio...");
          exit(0); //exit(0) tanca tot
        default:
          print("Opcio no disponible");
      }
    }
  }
//llisto la botiga demanant el estil de joc que vol
  void _llistarBotiga(VistaUsuari vista) {
    String estil = vista.demanarEstilFiltre();
    
    print("--- CATALEG DE JOCS (${estil.toUpperCase()}) ---");
    
    var jocsFiltrats;
    if (estil == 'tots'){
      jocsFiltrats = _botigaJocs;
    } else{
      jocsFiltrats = _botigaJocs.where((joc) => joc.estil == estil);// where agafa tots els objectes qeu concideixen amb la comparacio que he fet
    }

    if (jocsFiltrats.isEmpty) {
      print("No s'han trobat jocs d'aquest estil.");
    } else {
      for (var joc in jocsFiltrats) {
        // mostro les dades del joc
        print("'${joc.codi}' ${joc.nom} | Estil: ${joc.estil} | Preu: ${joc.preuCompra}€");
      }
    }
  }

  void _comprarJoc(VistaUsuari vista) {
  // a traves de la vista demano el codi del joc
  String codi = vista.demanarCodiJoc();

  try {
    // busco el joc a la botiga
    // firstWhere busca el primer joc amb aquest codi
    Videojoc jocTrobat = _botigaJocs.firstWhere((j) => j.codi == codi);

    // creo la llicencia de compra amb el named constructor que he creat
    Llicencia novaLlicencia = Llicencia.compra();

    // li asigno la llicencia al usuari actiu
    _usuariActiu!.adquirirLlicencia(jocTrobat.codi, novaLlicencia);

    print("fet, has comprat: ${jocTrobat.nom}");
    print("llicencia: ${novaLlicencia.id}");
  } catch (e) {
    // faig el catch perque si amb el firstwhere no trova el codi salti l'error
    print("Error: el codi $codi no existeix a la botiga");
  }
  }
  void _llogarJoc(VistaUsuari vista) {
    String codi = vista.demanarCodiJoc();
    try {
      //utilitzo el firstwhere tal i com a la compra
      Videojoc jocTrobat = _botigaJocs.firstWhere((j) => j.codi == codi);
      
      // aqui utilitzo el named constructor de lloguer
      Llicencia novaLlicencia = Llicencia.lloguer();
      _usuariActiu!.adquirirLlicencia(jocTrobat.codi, novaLlicencia);

      print("Has llogat ${jocTrobat.nom}");
    } catch (e) {
      print("Error: No s'ha trobat el joc amb el codi $codi.");
    }
  }
  void _provarJoc(VistaUsuari vista) {
    String codi = vista.demanarCodiJoc();
    try {
      //utilitzo el firstwhere tal i com a la compra i lloguer
      Videojoc jocTrobat = _botigaJocs.firstWhere((j) => j.codi == codi);
      
      // faig servir el Named Constructor de prova
      Llicencia novaLlicencia = Llicencia.prova();
      _usuariActiu!.adquirirLlicencia(jocTrobat.codi, novaLlicencia);

      print("tens una demo de ${jocTrobat.nom} (3h de joc)");
    } catch (e) {
      print("Error: No s'ha trobat el joc amb codi '$codi'.");
    }
  }
  void _llistarAmics() {//imprimeixo la llista d'amics de l'usuari actiu
    print("--- llista d'amics ---");
    if (_usuariActiu!.amics.isEmpty) {
      print("no tens amics");
    } else {
      for (var emailAmic in _usuariActiu!.amics) {
        print("- $emailAmic");
      }
    }
  }
  void _ferNouAmic(VistaUsuari vista) { //metode per afegir un amic a la llista d'amics de l'usuari actiu
    String emailAmic = vista.demanarEmail();
    
    // amb el metode any (que ja he utilitzat anteriorment, comprova si existeix dins de la llista y retorna true o false) comprovo si existeix l'usuari
    bool existeix = _usuaris.any((u) => u.email == emailAmic);
    
    if (existeix) {
      _usuariActiu!.afegirAmic(emailAmic);
      print("$emailAmic ara es amic teu");
    } else {
      print("Error: L'usuari no existeix");
    }
  }
  void _donarJoc(VistaUsuari vista) {
  //recullo les dades necessaries que son el codi del joc i l'email
  String codiJoc = vista.demanarCodiJoc();
  String emailAmic = vista.demanarEmail();
  

  // comprovo que sigui amic
  if (!_usuariActiu!.amics.contains(emailAmic)) {
    print("Error: Només pots donar jocs a usuaris de la teva llista d'amics.");
  } else if(!_usuariActiu!.llicencies.containsKey(codiJoc)){ //comprovo que tingui el joc
    print("Error: No tens cap llicència del joc");
  } else {//comprovo els limits de canvis de propietari, nomes es pot donar si en te disponibles.
    Llicencia llicenciaADonar = _usuariActiu!.llicencies[codiJoc]!;
    if(llicenciaADonar.canvisPropietari <= 0){
      print("Error: Aquesta llicència no permet més canvis de propietari.");
    }else{
    // transfereixo la llicencia
    try {
      // agafo l'objecte usuari de l'amic a la llista d'usuaris (utilitzo firstwhere con en alguns casos anteriors)
      Usuari amic = _usuaris.firstWhere((u) => u.email == emailAmic);

      llicenciaADonar.reduirCanvis(); //resto un canvi

      amic.adquirirLlicencia(codiJoc, llicenciaADonar);//passo la llicencia a l'amic

      _usuariActiu!.llicencies.remove(codiJoc);// i li trec a l'usuari actual

      print("Has donat la llicencia al teu amic.");
    } catch (e) {
      print("Error: No s'ha pogut trobar l'usuari amic en el sistema.");
    }
    }
    
  }
  }
  void _jugar(VistaUsuari vistaU) {
  String codi = vistaU.demanarCodiJoc();
  //agafo l'objecte joc de la botiga amb el codi
    
  //comprovo que l'usuari tingui la llicencia
  if (!_usuariActiu!.llicencies.containsKey(codi)) {
    print("Error: No tens cap llicència per a aquest joc.");
    return;
  } else{
    Videojoc joc = _botigaJocs.firstWhere((j) => j.codi == codi);
    Llicencia llicencia = _usuariActiu!.llicencies[codi]!;
    // miro si es una demo i si te temps disponible
    if (llicencia.tipus == "Prova" && llicencia.tempsJoc <= 0) {
      print("Error: S'ha esgotat el temps de la demo (3h).");
    } else{
      _bucleJoc(joc, llicencia);//entro al bucle de joc si el joc es jugable.
    }
  }
}

void _bucleJoc(Videojoc joc, Llicencia llicencia) {
  bool sortirJoc = false;
  VistaJoc vistaJ = VistaJoc();

  while (!sortirJoc) {
    vistaJ.printMenu(joc); //mostro el menu
    String opcio = AskData.askString("Tria opció:").toUpperCase().trim();

    switch (opcio) {
      case 'H':
        print(joc.mostrarHighscores());
        break;
      case 'P':
        _registrarPuntuacio(joc, vistaJ);
        break;
      case 'E':
        // resto 1h amb aquest metode que si es demo resta
        llicencia.restarHora();
        sortirJoc = true;
        break;
      case 'T':
        exit(0); //exit surt directament 
      default:
        print("Opció no vàlida.");
    }
  }
  }
  void _registrarPuntuacio(Videojoc joc, VistaJoc vista) {
    String input = vista.demanarPuntuacio();
    
    // faig servir un switch per veure quin cas de la sealed class es.
    //gracies al switch sabre quina dada guardar a la generica (T)
    switch (joc) {
      case JocPunts j:
        int? punts = int.tryParse(input);//faig el tryparse que si no es un int em dona null
        if (punts != null) {//si es null vol dir que no era un int
          if (!j.puntuacions.containsKey(_usuariActiu!.email)) {// comprovo si l'usuari te una llista de puntuacio, si no la te, la creo
            j.puntuacions[_usuariActiu!.email] = [];
          }       
          //ara que ja te llista, afegeixo la puntuacio
          j.puntuacions[_usuariActiu!.email]!.add(punts); 
          print("puntuacio registrada");
        }
        break;
      case JocSpeedRun j:
        // medire la puntuacio en minuts
        int? minuts = int.tryParse(input);
        if (minuts != null) {
          Duration temps = Duration(minutes: minuts);// creo una variable duration a la que dic que es medeixi en minuts i li poso les dades de input
          if (!j.puntuacions.containsKey(_usuariActiu!.email)) {//igual que abans comprovo si l'usuari te llista de puntuacio
            j.puntuacions[_usuariActiu!.email] = [];
          }

          // afegeixo el duration a la llista de puntuacio del usuari
          j.puntuacions[_usuariActiu!.email]!.add(temps);
          print("temps afegit correctament");
        }
        break;
    }
  }
}