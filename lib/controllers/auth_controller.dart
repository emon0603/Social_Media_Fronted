import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/api_client.dart';
import '../services/auth_service.dart';
import '../models/user.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;
  var token = ''.obs;
  var user = Rxn<User>();

  late AuthService authService;

  @override
  void onInit() {
    super.onInit();
    loadToken();
    authService = AuthService(ApiClient());
  }

  void loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    token.value = prefs.getString('token') ?? '';
    if (token.value.isNotEmpty) fetchProfile();
  }

  Future<void> saveToken(String t) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', t);
    token.value = t;
  }

  Future<void> register(String name, String email, String password) async {
    try {
      isLoading.value = true;
      final res = await authService.register(name, email, password, password);
      final data = res.data;
      await saveToken(data['token']);
      user.value = User.fromJson(data['user']);
      Get.offAllNamed('/profile');
    } catch (e) {
      rethrow;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;
      final res = await authService.login(email, password);
      final data = res.data;
      await saveToken(data['token']);
      user.value = User.fromJson(data['user']);
      Get.offAllNamed('/profile');
    } catch (e) {
      rethrow;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchProfile() async {
    try {
      isLoading.value = true;
      final res = await authService.profile(token.value);
      user.value = User.fromJson(res.data);
    } catch (e) {
      // token invalid or network error
      token.value = '';
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('token');
      Get.offAllNamed('/login');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    try {
      isLoading.value = true;
      await authService.logout(token.value);
    } catch (e) {
      // ignore
    } finally {
      token.value = '';
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('token');
      user.value = null;
      isLoading.value = false;
      Get.offAllNamed('/login');
    }
  }
}
