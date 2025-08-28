import "dart:math";
import 'dart:io';
import 'dart:core';

void main() {
  stdout.write("Please enter a number:\n");

  String? input = stdin.readLineSync();
    if (input != null && input.isNotEmpty) {
        int number = int.parse(input);
        if (isPrime(number)) {
        print("$number is a prime number.");
        } else {
        print("$number is not a prime number.");
        }
    } else {
        print("Invalid input.");
    }

}

bool isPrime(int number) {
  if (number < 2) return false;
  for (int i = 2; i <= sqrt(number).toInt(); i++) {
    if (number % i == 0) return false;
  }
  return true;
}