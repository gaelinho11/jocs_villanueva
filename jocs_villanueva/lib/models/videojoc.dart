//creo la classe abstracta
//i amb <T> la faig generica
sealed class Videojoc<T> {
  final String nom;
  final String codi;
  final String estil;
  final double preuCompra;
  final double preuLloguer;

  //faig un map per als highscores de key li poso String perque sera el email i el valor un List<T> per als punts
  Map<String, List<T>> puntuacions = {};

  Videojoc(this.nom, this.codi, this.estil, this.preuCompra, this.preuLloguer);

  //aquest es el metode abstracte, des de cada joc decidire com es mostren els punts
  String mostrarHighscores();
  
  //metode abstracte tmb
  void printRepteDia();
}

// --- SUBCLASSES DINS DE LA MATEIXA BIBLIOTECA ---

class JocPunts extends Videojoc<int> {
  JocPunts(super.nom, super.codi, super.estil, super.preuC, super.preuL);

  @override
  void printRepteDia() {
  print("Guanya 3 partides seguides per superar el repte!");
  }

  @override
  String mostrarHighscores() {
    if (puntuacions.isEmpty){
      return "Encara no hi ha puntuacions!";
    } else{
      // converteixo el map en una llista normal per poder ordenar el top
      List<MapEntry<String, int>> totesLesPuntuacions = [];
      puntuacions.forEach((email, llistaPunts) {//recorro el arraylist i vaig afegint-los
        for (var p in llistaPunts) {
          totesLesPuntuacions.add(MapEntry(email, p));
        }
      });

      // amb sort, ordeno les puntuacions de major a menor
      totesLesPuntuacions.sort((a, b) => b.value.compareTo(a.value));

      // agafo les 10 millors per printejar-les al top
      String ranking = "\nTOP 10 PUNTS\n";
      var top10 = totesLesPuntuacions.take(10);//amb .take(10 agafo les 10 primeres)
      int pos = 1;
      for (var entrada in top10) {//vaig recorrent el top 10 i vaig afegint per ordre al string del ranking
        ranking += "${pos++}. ${entrada.key}: ${entrada.value} punts\n";
      }
      return ranking;
    }
    }
}

class JocSpeedRun extends Videojoc<Duration> {
  JocSpeedRun(super.nom, super.codi, super.estil, super.preuC, super.preuL);

  @override
  void printRepteDia() {
  print("Acaba el joc en menys de 2 hores!");
  }

  @override
  String mostrarHighscores() {
    if (puntuacions.isEmpty){
      return "Encara no hi ha temps registrats!";
    }else{
      //converteixo el map en una llista normal com abans
      List<MapEntry<String, Duration>> totsElsTemps = [];
      puntuacions.forEach((email, llistaTemps) {
        for (var t in llistaTemps) {
          totsElsTemps.add(MapEntry(email, t));
        }
      });

      // com abans ordeno de major a menor
      totsElsTemps.sort((a, b) => a.value.compareTo(b.value));

      String ranking = "\nTOP 10 TEMPS (SPEEDRUN)\n";
      var top10 = totsElsTemps.take(10);
      int pos = 1;
      for (var entrada in top10) {
        String tempsFormatat = entrada.value.toString().split('.').first;// la durada no es veia be i d'aquesta forma que he buscat es veu be
        ranking += "${pos++}. ${entrada.key}: $tempsFormatat\n";
      }
      return ranking;
    }
    
  }
}
