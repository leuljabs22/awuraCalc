import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'views/calculatorview.dart';
import 'viewmodels/calculator_viewmodel.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CalculatorViewModel(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CalculatorView(),
    );
  }
}
