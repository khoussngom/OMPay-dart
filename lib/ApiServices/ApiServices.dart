import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:ompay/constants/apiUrl.dart';

class ApiServices {
  Future<List<dynamic>> getAllUsers() async {
    final response = await http.get(Uri.parse(ApiUrls['getUser']!));

    if (response.statusCode == 200) {
      final List<dynamic> users = jsonDecode(response.body);
      List<dynamic> usersList = users;
      return usersList;
    } else {
      throw Exception('Erreur lors de la récupération des utilisateurs: ${response.statusCode}');
    }
  }

  Future<void> createUser(Map<String, dynamic> userData) async {
    final response = await http.post(
      Uri.parse(ApiUrls['createUser']!),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(userData),
    );

    if (response.statusCode != 201) {
      throw Exception('Erreur lors de la création de l\'utilisateur: ${response.statusCode} , ${response.body}');
    }
  }
}