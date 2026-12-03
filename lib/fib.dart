import 'package:flutter/material.dart';
import 'package:flutter_application_1/calculator.dart';

class Fib extends StatelessWidget {
  final Calculator calculator;

  const Fib({super.key, required this.calculator});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<int>(
      stream: calculator.fibonacciSequence(),
      builder: (context, snapshot) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              snapshot.hasData
                  ? 'Fibonacci seq: ${snapshot.data}'
                  : 'Calculating...',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ],
        );
      },
    );
  }
}
