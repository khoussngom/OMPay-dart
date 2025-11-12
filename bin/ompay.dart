import 'dart:io';
import 'package:ompay/views/UserViews.dart';
import 'package:ompay/views/AuthViews.dart';
import 'package:ompay/views/CompteViews.dart';

void main() async {
  final userView = UserView();
  final authViews = AuthViews();
  final compteViews = CompteViews();

  while (true) {
    print('\n=== Menu OMpay ===');
    print('1. Afficher la liste des utilisateurs');
    print('2. Créer un utilisateur');
    print('3. Se connecter');
    print('4. Afficher détail compte');
    print('5. Quitter');

    stdout.write('Choisissez une option: ');
    final input = stdin.readLineSync();

    switch (input) {
      case '1':
        await userView.displayUsers();
        break;
      case '2':
        await userView.createUser();
        break;
      case '3':
        await authViews.loginView();
        break;
      case '4':
        await compteViews.afficherDetailCompte();
        break;
      case '5':
        print('Au revoir !');
        exit(0);
      default:
        print('Option invalide, veuillez réessayer.');
    }
  }
}
