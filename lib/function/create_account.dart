import 'dart:io';
import '../classes/account.dart';

void createAccount() {
  // set name
  print('Enter Your Name:');
  String name = stdin.readLineSync()!;
  // set id
  int? Id;
  bool isUnique = false;
  while (!isUnique) {
    print('Enter Your Id:');
    String? input = stdin.readLineSync();
    if (input == null || input.isEmpty) {
      print("Id can't be empty ");
      continue;
    }
    Id = int.tryParse(input);
    if (Id == null) {
      print("Id must be a number ");
      continue;
    }
    isUnique = true;
    for (var acc in accounts) {
      if (acc.Id == Id) {
        print("This Id already exists, enter another ");
        isUnique = false;
        break;
      }
    }
  }
  // set password
  String password = '';
  bool checkPass = true;
  while (checkPass) {
    print('Enter Your Password account:');
    String? pass = stdin.readLineSync();
    if (pass == null || pass.isEmpty) {
      print("Password can't be empty ");
      continue;
    }
    print('Enter your password again:');
    String? passAgain = stdin.readLineSync();
    if (passAgain != pass) {
      print("Passwords do not match ");
      continue;
    }
    password = pass;
    checkPass = false;
  }
  //set pin
  int pin = 0;
  bool checkPin = true;
  while (checkPin) {
    print('Enter Your PIN (3 or 4 digits):');
    String? pinInput = stdin.readLineSync();
    if (pinInput == null || pinInput.isEmpty || int.tryParse(pinInput) == null) {
      print("PIN must be a number ");
      continue;
    }
    if (pinInput.length < 3 || pinInput.length > 4) {
      print("PIN must be 3 or 4 digits ");
      continue;
    }
    print('Enter your PIN again:');
    String? pinAgain = stdin.readLineSync();
    if (pinAgain != pinInput) {
      print("PIN does not match ");
      continue;
    }

    pin = int.parse(pinInput);
    checkPin = false;
  }
  // create object from class to collect attribute
  DitalsAccount account = DitalsAccount(
    name: name,
    Id: Id!,
    password: password,
    pin: pin,
  );
// add account to list of object 

  accounts.add(account);
  
  print("Account created successfully ✅");
}