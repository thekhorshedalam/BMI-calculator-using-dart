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
  print('Enter weight (kg):');
  double weight = double.parse(stdin.readLineSync()!);
  
  print('Enter height (m):');
  double height = double.parse(stdin.readLineSync()!);
  
  double bmi = calculateBMI(weight, height);
  String category = getBMICategory(bmi);
  
  print('Your BMI is: ${bmi.toStringAsFixed(2)}');
  print('Category: $category');
}