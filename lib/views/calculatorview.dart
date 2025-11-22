import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/calculator_viewmodel.dart';

class CalculatorView extends StatelessWidget {
  const CalculatorView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<CalculatorViewModel>(context);

    return Scaffold(
      backgroundColor: Colors.orange[50],
      appBar: AppBar(
        title: const Text("Awura Calculator"),
        backgroundColor: const Color.fromARGB(255, 140, 150, 0),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Number 1"),
              onChanged: vm.setNum1,
            ),
            TextField(
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Number 2"),
              onChanged: vm.setNum2,
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 10,

              children: [
                ElevatedButton(
                  onPressed: () => vm.calculate("+"),
                  child: const Text("+"),
                ),
                ElevatedButton(
                  onPressed: () => vm.calculate("-"),
                  child: const Text("-"),
                ),
                ElevatedButton(
                  onPressed: () => vm.calculate("*"),
                  child: const Text("*"),
                ),
                ElevatedButton(
                  onPressed: () => vm.calculate("/"),
                  child: const Text("/"),
                ),
                ElevatedButton(
                  onPressed: () => vm.calculate("%"),
                  child: const Text("%"),
                ),
              ],
            ),
            const SizedBox(height: 30),
            Text("Result: ${vm.result}", style: const TextStyle(fontSize: 24)),
          ],
        ),
      ),
    );
  }
}
