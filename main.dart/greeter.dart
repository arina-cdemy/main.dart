import 'dart:io';
import 'dart:core';


  void main() {
    stdout.write("Please enter your name:\n");
    String? name = stdin.readLineSync();
    stdout.write("Please enter your surname:\n");
    String? surname = stdin.readLineSync();
    stdout.write("Please enter your age:\n");
    String? ageInput = stdin.readLineSync();

    if (name != null && name.isNotEmpty && surname != null && surname.isNotEmpty && ageInput != null && ageInput.isNotEmpty && int.tryParse(ageInput) != null) {
      int age = int.parse(ageInput);
      greet(name, surname, age);
    } else {
      print("Invalid input.");
    }
  }

  void greet(String name, String surname, int age) {
  
    String timeBasedGreeting = getTimeBasedGreeting(name, surname, age);
    if (age < 40) {
      print("Hello, $name!");
    } else {
      print(timeBasedGreeting);
    }
  }

  String getTimeBasedGreeting(String name, String surname, int age) {
    var hour = DateTime.now().hour;
    if (hour < 12) {
      return "Good morning, $name $surname!";
    } else if (hour < 18) {
      return "Good afternoon, $name $surname!";
    } else {
      return "Good evening, $name $surname!";
    }
  }