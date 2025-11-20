import 'package:dio/dio.dart';
import 'api_client.dart';

class AuthService {
  final ApiClient client;
  AuthService(this.client);

  Future<Response> register(String name, String email, String password, String passwordConfirmation) {
    return client.dio.post('/register', data: {
      'name': name,
      'email': email,
      'password': password,
      'password_confirmation': passwordConfirmation
    });
  }

  Future<Response> login(String email, String password) {
    return client.dio.post('/login', data: {
      'email': email,
      'password': password
    });
  }

  Future<Response> profile(String token) {
    final authClient = ApiClient(token: token);
    return authClient.dio.get('/profile');
  }

  Future<Response> logout(String token) {
    final authClient = ApiClient(token: token);
    return authClient.dio.post('/logout');
  }
}
