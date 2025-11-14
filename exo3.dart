void verifierMotdepasse(String mp) {
  if (mp.length < 6) {
    throw Exception("Mdp trop court");
  }
}

void main() {
  try {
    verifierMotdepasse("123");
    print("mdp valide");
  } catch (e) {
    print("Erreur : $e");
  }
}
