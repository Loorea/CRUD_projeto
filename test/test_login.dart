import 'package:http/http.dart' as http;
import 'dart:convert';

void main() async {
  print('Testando API DummyJSON...');
  
  try {
    final response = await http.post(
      Uri.parse('https://dummyjson.com/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'username': 'emilys',
        'password': 'emilyspass',
      }),
    );
    
    print('Status: ${response.statusCode}');
    print('Resposta: ${response.body}');
    
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print('Login bem sucedido!');
      print('Usuário: ${data['firstName']} ${data['lastName']}');
      print('Token: ${data['token']}');
    } else {
      print('Falha no login');
    }
  } catch (e) {
    print('Erro: $e');
  }
}