import '../entities/AuthDto.dart';
import '../services/AuthSession.dart';
import 'package:ompay/constants/apiUrl.dart';
import 'package:ompay/services/BaseService.dart';

class AuthApiService extends BaseService {
  Future<void> login(Map<String, String> authDto) async {
    final data = await post(ApiUrls['login']!, headers: {'Content-Type': 'application/x-www-form-urlencoded'}, body: authDto);
    AuthSession.token = data['accessToken'];
  }
}