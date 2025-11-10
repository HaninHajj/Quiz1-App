import 'package:flutter/material.dart';
import 'package:hanin_alhajj/tea_or_coffee.dart';

void main() {
  runApp(const TeaOrCoffeeApp());
}

class TeaOrCoffeeApp extends StatelessWidget {
  const TeaOrCoffeeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: TeaOrCoffee());
  }
}
