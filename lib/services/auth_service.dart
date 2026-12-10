import '../core/api_client.dart';

class AuthService {
  Future<void> signIn(String email, String pass) async {
    final r = await ApiClient.call('POST', 'login', body: {'email': email, 'password': pass});
    await ApiClient.setToken(r['token']);
  }

  /// Création de compte client : le serveur renvoie directement un token.
  Future<void> register({required String name, required String phone, required String email, required String pass}) async {
    final r = await ApiClient.call('POST', 'register', body: {'name': name, 'phone': phone, 'email': email, 'password': pass});
    await ApiClient.setToken(r['token']);
  }

  Future<void> signOut() => ApiClient.setToken(null);
}
