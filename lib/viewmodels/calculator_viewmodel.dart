import 'package:flutter/material.dart';
import '../model/calculator_model.dart';

class CalculatorViewModel extends ChangeNotifier {
  double _number1 = 0;
  double _number2 = 0;
  String _result = "";

  String get result => _result;

  void setNum1(String value) {
    _number1 = double.tryParse(value) ?? 0;
  }

  void setNum2(String value) {
    _number2 = double.tryParse(value) ?? 0;
  }

  void calculate(String operations) {
    final model = CalculatorModel(number1: _number1, number2: _number2);
    double res;

    switch (operations) {
      
      case "+":
        res = model.addition();
        break;
      
      case "-":
        res = model.subtraction();
        break;
      
      case "*":
        res = model.multiplication();
        break;
      
      case "/":
        res = model.division();
        break;
        
      case "%":
        res = model.modulus();
        break;
      
      default:
        res = 0;
    }

    _result = res.toString();
    notifyListeners();
  }
}
