import 'package:http/http.dart' as http;
import '../entities/AuthDto.dart';
import '../services/AuthSession.dart';
import 'package:ompay/constants/apiUrl.dart';
import 'dart:convert';

class AuthApiService {
  Future<void> login(Map<String, String> authDto) async {
    final response = await http.post(
      Uri.parse(ApiUrls['login']!),
      headers: {'Content-Type': 'application/x-www-form-urlencoded'},
      body: authDto,
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      AuthSession.token = data['token'];
    } else {
      throw Exception('connexion échouée: ${response.body}');
    }
  }
}