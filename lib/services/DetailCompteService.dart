import 'package:ompay/entities/DetailCompte.dart';
import '../ApiServices/CompteApiService.dart';

class DetailCompteService {
  final CompteApiService _compteApiService = CompteApiService();

  Future<DetailCompte> getDetailCompte() async {
    final response = await _compteApiService.getDetailCompte();
    return DetailCompte.fromJson(response);
  }
}
