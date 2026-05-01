import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'api_client.dart';

class AuthService {
  static const _tokenKey = 'auth_token';

  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
    ApiClient.setToken(token);
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  static Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    ApiClient.clearToken();
  }

  static Future<Map<String, dynamic>> login(
      String email, String password) async {
    try {
      final response = await ApiClient.post('/login', {
        'email': email,
        'password': password,
      });
      return response.data;
    } on DioException catch (e) {
      String errorMessage;
      if (e.response != null) {
        final statusCode = e.response!.statusCode;
        final data = e.response!.data;
        if (statusCode == 401) {
          errorMessage = 'Email ou mot de passe incorrect';
        } else if (statusCode == 422) {
          final errors = data['errors'];
          if (errors is Map) {
            errorMessage = errors.values.first.first;
          } else {
            errorMessage = data['message'] ?? 'Données invalides';
          }
        } else {
          errorMessage = 'Erreur $statusCode: ${data['message'] ?? data}';
        }
      } else if (e.type == DioExceptionType.connectionTimeout) {
        errorMessage = 'Connexion au serveur trop lente (timeout)';
      } else if (e.type == DioExceptionType.receiveTimeout) {
        errorMessage = 'Le serveur met trop de temps à répondre';
      } else if (e.type == DioExceptionType.connectionError) {
        errorMessage =
            'Impossible de joindre le serveur. Vérifiez l\'URL et le réseau.';
      } else {
        errorMessage = e.message ?? 'Erreur réseau inconnue';
      }
      throw Exception(errorMessage);
    }
  }
}
