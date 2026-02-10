import 'package:jocs_villanueva/models/llicencia.dart';
class Usuari {
  //els creo privats amb la _
  String _email; 
  String _nick;
  String _password;
  final DateTime _dataCreacio; //la data la poso final perque no canvia mai
  List<String> _amics;

  // map per les llicencies la clau es el codi del joc i el valor un objecte llicencia
  Map<String, Llicencia> _llicencies = {};

  Usuari(this._email, this._nick, this._password)
      :_dataCreacio = DateTime.now(), //agafo la data actual
      _amics = []; //inicialitzo la llista d'amics buida

  //getters
  String get email => _email;
  String get nick => _nick;
  String get password => _password;
  List<String> get amics => _amics;
  Map<String, Llicencia> get llicencies => _llicencies;

//amb auqest metode afegeixo una llicencia al usuari
  void adquirirLlicencia(String codiJoc, Llicencia llicencia) {
    _llicencies[codiJoc] = llicencia;
  }

  //metode d'afegir amic
  void afegirAmic(String emailAmic) {
    if (!_amics.contains(emailAmic)) {//si l'email que rebo no esta a la llista d'amics l'afegeixo
      _amics.add(emailAmic);
    }
  }

  @override//el tostring de l'usuari amb el nick i l'email
  String toString() => "Usuari: $_nick ($_email)";
}