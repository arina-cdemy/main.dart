
import "dart:io";
import "dart:math";
import 'dart:core';


void main() {
  stdout.write("How many times do you want to roll the dice?\n");
  String? input = stdin.readLineSync();


  if (input != null && input.isNotEmpty && int.tryParse(input) != null) {
    int times = int.parse(input);
    List<int> diceRolls = rollDice(times);
    int sixRolls = countSixes(diceRolls);
    print(sixRolls);
    
  if (sixRolls < 2) {
      print("You rolled ${diceRolls}");
    }
  } else {
    print('Invalid input.');
  }
}

List<int> rollDice(int times) {
  List<int> results = [];
  for (int i = 0; i < times; i++) {
    results.add(Random().nextInt(6) + 1);
  }
  return results;
}

int countSixes(List<int> results) {
  int count = 0;
  var totalRolls = 0;
  for (var i in results) {
    if (i == 6) {
      count++;
      if (count == 2) {
        print("Congratulations! You rolled two sixes in ${totalRolls} rolls.");
      }
    }
    totalRolls++;
  }
  return totalRolls;

}
