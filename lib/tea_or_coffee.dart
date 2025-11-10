import 'package:flutter/material.dart';

class TeaOrCoffee extends StatefulWidget {
  const TeaOrCoffee({super.key});

  @override
  State<TeaOrCoffee> createState() => _TeaOrCofeeState();
}

class _TeaOrCofeeState extends State<TeaOrCoffee> {
  String choice = '❓';
  int teaVotes = 0;
  int coffeeVotes = 0;
  int drink = 0;
  final List<String> drinks = ['🍵', '☕'];
  String getTea() {
    return choice = '🍵';
  }

  String getCoffee() {
    return choice = '☕';
  }

  void getDrink() {
    drink = (drink + 1) % drinks.length;
  }

  void reset() {
    choice = '❓';
    teaVotes = 0;
    coffeeVotes = 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text('$choice'),
            SizedBox(height: 6),
            Row(
              children: [
                ElevatedButton(onPressed: getTea, child: Text('Vote Tea')),

                SizedBox(width: 6),
                ElevatedButton(
                  onPressed: getCoffee,

                  child: Text('Vote Coffee'),
                ),
              ],
            ),
            SizedBox(height: 6),
            ElevatedButton(onPressed: reset, child: Text('Reset')),
            SizedBox(height: 10),
            Text('Tea Votes: $teaVotes'),
            SizedBox(height: 6),
            Text('Coffee Votes: $coffeeVotes'),
          ],
        ),
      ),
    );
  }
}
