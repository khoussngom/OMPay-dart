import 'dart:convert';
import 'package:ompay/constants/apiUrl.dart';
import 'package:ompay/services/BaseService.dart';

class ApiServices extends BaseService {
  Future<List<dynamic>> getAllUsers() async {
    final data = await get(ApiUrls['getUser']!);
    return data as List<dynamic>;
  }

  Future<void> createUser(Map<String, dynamic> userData) async {
    await post(ApiUrls['createUser']!, headers: {'Content-Type': 'application/json'}, body: jsonEncode(userData));
  }
}