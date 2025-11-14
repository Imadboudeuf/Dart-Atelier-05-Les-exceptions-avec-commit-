class MotdepasseCourtException implements Exception {
  String message;
  MotdepasseCourtException(this.message);

  @override
  String toString() => "Erreur : $message";
}

void verifierMotdepasse(String mp) {
  if (mp.length < 6) {
    throw MotdepasseCourtException("mdp trop court (minimum 6 caractères)");
  }
}

void main() {
  try {
    verifierMotdepasse("123");
    print("mdp valide");
  } catch (e) {
    print(e);
  }
}
