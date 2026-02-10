extension EmailValidator on String {
  bool isValidEmail() {
    //he trobat aquesta expressió a internet que valida que sigui un email vàlid
    final emailRegExp = RegExp(r"^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
    return emailRegExp.hasMatch(this);
  }
}