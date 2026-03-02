import 'dart:io';
import '../../classes/account.dart';

void financialServices(DitalsAccount account) {
  bool loop = true;
  while (loop) {
    print("\nEnter '1' to Withdraw");
    print("\nEnter '2' to Deposit");
    print("\nEnter '3' to Check Balance");
    print("\nEnter '4' to Logout");

    String option = stdin.readLineSync()!;

    if (option == "1") {
      if (account.withdrawMethod()) {
        print("Logging out...\n");
        loop = false;
      }
    } else if (option == "2") {
      if (account.withdrawMethod()) {
        print("Logging out...\n");
        loop = false;
      }
    } else if (option == "3") {
      // account.checkBalance();
      if (account.checkBalance()) {
        financialServices(account);
      }
    } else if (option == "4") {
      print("Logging out...");
      loop = false;
    } else {
      print("Invalid option");
    }
  }
}
