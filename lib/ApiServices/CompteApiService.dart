import 'dart:convert';
import 'package:ompay/constants/apiUrl.dart';
import 'package:ompay/services/AuthSession.dart';
import 'package:ompay/services/BaseService.dart';

class CompteApiService extends BaseService {
  Future<List<dynamic>> fetchComptes() async {
    final data = await get('$baseUrl/comptes');
    return data as List<dynamic>;
  }

  Future<Map<String, dynamic>> getDetailCompte() async {
    final data = await get(ApiUrls['getDetailCompte']!, headers: {'Authorization': 'Bearer ${AuthSession.token}'});
    return data['data'];
  }

  Future<dynamic> createCompte(Map<String, dynamic> compteData) async {
    final data = await post(ApiUrls['createCompte']!, headers: {'Content-Type': 'application/json'}, body: jsonEncode(compteData));
    return data;
  }
}