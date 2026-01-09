import 'dart:io';

double calculateBMI(double weight, double height) {
  return weight / (height * height);
}

String getBMICategory(double bmi) {
  if (bmi < 18.5) return 'Underweight';
  if (bmi <= 24.9) return 'Normal';
  if (bmi <= 29.9) return 'Overweight';
  return 'Obese';
}

void main() {
  // Taking weight input
  stdout.write('Enter your weight (kg): ');
  double weight = double.parse(stdin.readLineSync()!);

  // Taking height input
  stdout.write('Enter your height (meters): ');
  double height = double.parse(stdin.readLineSync()!);

  double bmi = calculateBMI(weight, height);
  String category = getBMICategory(bmi);

  print('Your BMI is: ${bmi.toStringAsFixed(2)}');
  print('Category: $category');
}
