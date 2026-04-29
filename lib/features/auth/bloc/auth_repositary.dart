class AuthRepository {
  Future<String> login(String email, String password) async {

    await Future.delayed(Duration(seconds: 2));

    if (email == "lf.deepan@gmail.com" && password == "Logic") {
      return email;
    } else {
      throw Exception("Invalid credentials");
    }
  }
}