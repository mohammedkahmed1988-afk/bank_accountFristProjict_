import 'dart:io';

class DitalsAccount {
  late String name;
  late int Id;
  late String password;
  late int pin;
  late double amount;
  double _balance = 0;
  DitalsAccount({
    required this.name,
    required this.password,
    required this.Id,
    required this.pin,
  });
  // method to withdrow
  bool withdrawMethod() {
    while (true) {
      print("Enter the amount to withdraw:");
      double? amount = double.tryParse(stdin.readLineSync() ?? "");
      print("Enter your pin to withdraw:");
      int? pin2 = int.tryParse(stdin.readLineSync() ?? "");
      if (pin2 == null) {
        print("Invalid PIN format ");
        continue;
      }
      if (pin2 != pin) {
        print("Wrong PIN ");
        continue;
      }
      if (amount == null || amount <= 0) {
        print("Invalid amount ");
        continue;
      }
      if (amount > _balance) {
        print(
          "Your balance is insufficient  Current balance: \($_balance\) 'try agin'",
        );
        return true;
      }
      _balance -= amount;
      print("Withdrawal successful");
      print("Withdrawn: $amount");
      print("Your new balance: $_balance\n");

      return true;
    }
  }

  bool depositMethod() {
    while (true) {
      print("Enter the amount to deposit:");
      double? amount = double.tryParse(stdin.readLineSync() ?? "");

      print("Enter your pin to deposit:");
      int? pin2 = int.tryParse(stdin.readLineSync() ?? "");

      if (pin2 == null) {
        print("Invalid PIN format ");
        continue;
      }
      if (pin2 != pin) {
        print("Wrong PIN ");
        continue;
      }
      if (amount == null || amount <= 0) {
        print("Invalid amount ");
        continue;
      }
      _balance += amount;
      print("deposet successful , deposet: $amount");
      print("Your new balance: $_balance\n");
      return true;
    }
  }

  bool checkBalance() {
    while (true) {
      print("Enter your pin to check your balance:");
      int? pin2 = int.tryParse(stdin.readLineSync()!);
      if (pin2 == null || pin2 != pin) {
        print("Wrong PIN ");
        continue;
      }
      print("Your balance: $_balance\n");
      return true;
    }
  }
}

// create list of objects to storeg the data
List<DitalsAccount> accounts = [
  DitalsAccount(name: "mohammed", Id: 1, password: "123", pin: 123),
  DitalsAccount(name: "ahmed", Id: 2, password: "123", pin: 123),
];
