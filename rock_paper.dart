import 'dart:io';
import 'dart:math';

void main(){

  print("===Rock Paper Scissors Game===");
  print("r = Rock, p = Paper, s = Scissors");
  print("q = Quit");


  Random random = Random();
  while(true){
    stdout.write("\Write your choice (r/p/s/q): ");
    String? userInput = stdin.readLineSync();
    if(userInput == null){
      continue;

    }
    String userChoice = userInput.trim().toLowerCase();
    // quit condition
    if(userChoice == "q"){
      print("Thanks for playing this game !!");
      break;

    }

    // valid input check

    if(userChoice !="r" && userChoice !="p" && userChoice !="s"){
      print("Invalid input, please try again.");
      continue;

    }
    // Computer choice

    List<String> options = ["r", "p", "s"];
    String computerChoice = options[random.nextInt(3)];

    // user choice
    if(userChoice =="r"){
      print("\nYour choice: Rock");
    }
    else if(userChoice == "p"){
      print("\nYour choice: Paper");
    }
    else{
      print("\nYour choice: Scissor");
    }
    // computer choice
    if(computerChoice =="r"){
      print("\nComputer choice: Rock");
    }
    else if(computerChoice == "p"){
      print("\nComputer choice: Paper");
    }
    else{
      print("\nComputer choice: Scissor");
    }

    // determine winner
    if(userChoice == computerChoice){
      print("It's a tie!");
    }
    else if(
    (userChoice == "r" && computerChoice == "s") ||
    (userChoice == "p" && computerChoice == "r") ||
    (userChoice == "s" && computerChoice == "p")){
      print("You win!");
    }
    else{
      print("Computer wins!");
    }

  }


}