import 'dart:math';

class Llicencia {
  late String _id; // aqui faig servir late perque l'id no el rebo, el creo al construcotr
  final String _tipus; 
  int _canvisPropietari;
  int _tempsJoc; 

  String get id => _id;
  String get tipus => _tipus;
  int get tempsJoc => _tempsJoc;
  int get canvisPropietari => _canvisPropietari;

  // Constructor privat
  Llicencia._internal(this._tipus, this._canvisPropietari, this._tempsJoc) {
    _id = _generarIdAleatori();
  }

  // aquests son els named constructors per cada tipus de llicencia
  Llicencia.compra() : this._internal("Compra", 3, -1); 
  Llicencia.lloguer() : this._internal("Lloguer", 0, -1);
  Llicencia.prova() : this._internal("Prova", 0, 3);

  // Amb aquest metode genero un id aleatori de 10 caracters
  String _generarIdAleatori() {
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    Random rnd = Random();
    // genero el id amb caracters aleatoris de chars
    return String.fromCharCodes(Iterable.generate(
        10, (_) => chars.codeUnitAt(rnd.nextInt(chars.length))));
  }

  // cada cop que es tanca el joc restem 1h si és demo
  void restarHora() {
    if (_tempsJoc > 0) _tempsJoc--;
  }
  void reduirCanvis() {
  if (_canvisPropietari > 0) _canvisPropietari--;// si te canvis disponibles li resto un
  }
}