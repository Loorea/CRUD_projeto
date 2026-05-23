import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/user.dart';

class SessionService {
  static const String _userKey = 'authenticated_user';
  static const String _isLoggedInKey = 'is_logged_in';

  Future<void> saveUser(User user) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userMap = {
        'id': user.id,
        'username': user.username,
        'email': user.email,
        'firstName': user.firstName,
        'lastName': user.lastName,
        'token': user.token,
      };
      
      await prefs.setString(_userKey, jsonEncode(userMap));
      await prefs.setBool(_isLoggedInKey, true);
      print('Usuário salvo com sucesso'); // Log para debug
    } catch (e) {
      print('Erro ao salvar usuário: $e');
    }
  }

  Future<User?> getUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? userJson = prefs.getString(_userKey);
      
      if (userJson != null && userJson.isNotEmpty) {
        final Map<String, dynamic> userData = jsonDecode(userJson);
        return User(
          id: userData['id'] ?? 0,
          username: userData['username'] ?? '',
          email: userData['email'] ?? '',
          firstName: userData['firstName'] ?? '',
          lastName: userData['lastName'] ?? '',
          token: userData['token'] ?? '',
        );
      }
    } catch (e) {
      print('Erro ao recuperar usuário: $e');
    }
    return null;
  }

  Future<bool> isLoggedIn() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final user = await getUser();
      final isLoggedIn = user != null && user.token.isNotEmpty;
      print('Status login: $isLoggedIn'); // Log para debug
      return isLoggedIn;
    } catch (e) {
      print('Erro ao verificar login: $e');
      return false;
    }
  }

  Future<void> logout() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_userKey);
      await prefs.remove(_isLoggedInKey);
      print('Logout realizado com sucesso'); // Log para debug
    } catch (e) {
      print('Erro ao fazer logout: $e');
    }
  }

  Future<String?> getToken() async {
    final user = await getUser();
    return user?.token;
  }
}