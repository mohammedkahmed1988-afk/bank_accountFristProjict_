import 'dart:io';
import '../classes/account.dart';
DitalsAccount? login() {
  int i = 3;
  int? Id;
  while (Id == null) {
    print('Enter Your Id :');
    String? inputId = stdin.readLineSync();
    if (inputId == null || inputId.isEmpty) {
      print("Id can't be empty ");
      continue;
    }
    Id = int.tryParse(inputId);
    if (Id == null) {
      print("Id must be a number ");
    }
  }
  DitalsAccount? foundAccount;
  for (var account in accounts) {
    if (account.Id == Id) {
      foundAccount = account;
      break;
    }
  }
  if (foundAccount == null) {
    print("Account Not Found ");
    return null;
  }
  while (i > 0) {
    print('Enter Your Password account :');
    String password = stdin.readLineSync()!;
    for (var account in accounts) {
      if (account.Id == Id && account.password == password) {
        print("'Login Successful Welcome ${account.name}'");
        return account;
      }
    }
    i--;
  }
  print("Login Failed");
  return null;
}
