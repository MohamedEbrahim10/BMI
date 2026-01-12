import 'dart:math';

class CalculatorBrain {
  CalculatorBrain({required this.height, required this.weight});

  final int height; // Height in cm
  final int weight; // Weight in kg

  double? _bmi;

  String calculateBMI() {
    _bmi = weight / pow(height / 100, 2);
    return _bmi!.toStringAsFixed(1); // Use '!' since _bmi is guaranteed to be non-null here
  }

  String getResult() {
    if (_bmi == null) {
      return 'Please calculate BMI first!';
    } else if (_bmi! >= 25) {
      return 'Overweight';
    } else if (_bmi! > 18.5) {
      return 'Normal';
    } else {
      return 'Underweight';
    }
  }

  String getInterpretation() {
    if (_bmi == null) {
      return 'Please calculate BMI first!';
    } else if (_bmi! >= 25) {
      return 'You are higher than normal weight. Try to exercise more!';
    } else if (_bmi! > 18.5) {
      return 'You have a normal body weight. Good job!';
    } else {
      return 'You are lower than normal weight. Try to eat more!';
    }
  }
}
