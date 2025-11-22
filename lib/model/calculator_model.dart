class CalculatorModel {
  double number1;
  double number2;

  CalculatorModel({required this.number1, required this.number2});

  double addition() => number1 + number2;
  double subtraction() => number1 - number2;
  double multiplication() => number1 * number2;
  double division() => number2 != 0 ? number1 / number2 : double.nan;
  double modulus() =>  number2!= 0 ? number1 % number2 : double.nan ;
}
