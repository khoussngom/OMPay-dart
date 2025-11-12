import 'dart:io';
import 'package:ompay/entities/DetailCompte.dart';
import 'package:ompay/services/DetailCompteService.dart';

class CompteViews {
  final DetailCompteService _detailCompteService = DetailCompteService();

  Future<void> afficherDetailCompte() async {
    try {
      DetailCompte detail = await _detailCompteService.getDetailCompte();
      print("Détails du compte:");
      print("Solde: ${detail.solde}");
      print("Numéro de téléphone: ${detail.numeroTelephone}");
      print("Date d'ouverture: ${detail.dateOuverture}");
      print("Transactions:");
      for (var tx in detail.transactions) {
        print(" - ${tx.type}: ${tx.montant} (${tx.date})");
      }
    } catch (e) {
      print("Erreur lors de la récupération des détails du compte: $e");
    }
  }
}
