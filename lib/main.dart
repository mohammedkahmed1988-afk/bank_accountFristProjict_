import 'dart:io';
import 'classes/account.dart';
import 'function/create_account.dart';
import 'function/login.dart';
import 'function/service/Services.dart';

void main() {
  bool loop = true;
  while (loop) {
    print('Enter "1" If You Have an Account  ');
    print('Enter "2" to Create a new account');

    String optian = stdin.readLineSync()!;

      if (optian == "1") {
        DitalsAccount? currentAccount = login();
        if (currentAccount != null) {
          financialServices(currentAccount);
        }
      } else if (optian == "2")
        createAccount();
      else if (optian == "3")
        loop = false;
      else
        print('invalid option\n Try again');
    }
  

}
