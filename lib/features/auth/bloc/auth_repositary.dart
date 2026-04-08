class AuthRepository {
  Future<String> login(String email, String password) async {
    // Example API call (replace with your real API)

    await Future.delayed(Duration(seconds: 2));

    if (email == "lf.deepan@gmail.com" && password == "Logic") {
      return email;
    } else {
      throw Exception("Invalid credentials");
    }
  }
}