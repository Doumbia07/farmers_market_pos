import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/auth_service.dart';
import '../services/api_client.dart';

class AuthState {
  final bool isLoggedIn;
  final Map<String, dynamic>? user;

  AuthState({required this.isLoggedIn, this.user});
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(AuthState(isLoggedIn: false)) {
    _initToken();
  }

  Future<void> _initToken() async {
    final token = await AuthService.getToken();
    if (token != null) {
      ApiClient.setToken(token);
      // Optionnel: récupérer l'utilisateur via /me
      try {
        final response = await ApiClient.get('/me');
        state = AuthState(isLoggedIn: true, user: response.data);
      } catch (e) {
        state = AuthState(isLoggedIn: false);
      }
    }
  }

  Future<void> login(String email, String password) async {
    final data = await AuthService.login(email, password);
    await AuthService.saveToken(data['token']);
    state = AuthState(isLoggedIn: true, user: data['user']);
  }

  Future<void> logout() async {
    await ApiClient.post('/logout', null);
    await AuthService.clearToken();
    state = AuthState(isLoggedIn: false);
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});
