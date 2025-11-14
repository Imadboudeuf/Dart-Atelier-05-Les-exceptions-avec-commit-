import 'dart:io';

class NombreNegatifException implements Exception {
  String message;
  NombreNegatifException(this.message);

  @override
  String toString() => "Erreur : $message";
}

void verifierNombre(int n) {
  if (n < 0) {
    throw NombreNegatifException("Le nombre ne peut pas être négatif");
  }
}

void main() {
  try {
    stdout.write("Entrez un nombre : ");
    String? saisie = stdin.readLineSync();

    int n = int.parse(saisie!);

    verifierNombre(n);

    print("Le carré de $n est : ${n * n}");
  } on NombreNegatifException catch (e) {
    print(e);
  } on FormatException {
    print("Format invalide : entrez un nombre valide !");
  } finally {
    print("Fin d'opération");
  }
}
