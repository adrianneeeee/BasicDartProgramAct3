import 'dart:io';

double numInput(String prompt) {
  stdout.write(prompt);
  return double.parse(stdin.readLineSync()!);
}

String operandChoice() {
  stdout.write("Enter the operand (+, -, *, /): ");
  return stdin.readLineSync()!;
}

void main() {
  try {
    double num1 = numInput("Enter the first number: ");
    double num2 = numInput("Enter the second number: ");
    String operator = operandChoice();
    double result;

    switch (operator) {
      case '+':
        result = num1 + num2;
        print("$num1 + $num2 = $result");
        break;
      case '-':
        result = num1 - num2;
        print("$num1 - $num2 = $result");
        break;
      case '*':
        result = num1 * num2;
        print("$num1 * $num2 = $result");
        break;
      case '/':
        if (num2 == 0) {
          print("Error: Division by zero is not allowed.");
        } else {
          result = num1 / num2;
          print("$num1 / $num2 = $result");
        }
        break;
      default:
        print("Invalid operator. Please enter one of (+, -, *, /)");
    }
  } catch (e) {
    print("Invalid input. Please enter valid numbers.");
  }
}
