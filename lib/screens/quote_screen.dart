import 'dart:math';
import 'package:flutter/material.dart';
import 'package:random_quote_gen/data/quotes.dart';

class QuoteScreen extends StatefulWidget {
  const QuoteScreen({super.key});

  @override
  State<QuoteScreen> createState() => _QuoteScreenState();
}

class _QuoteScreenState extends State<QuoteScreen> {
  int _currentIndex = 0;
  var _random = Random();
  void _inspireMe() {
    setState(() {
      int i = _currentIndex;
      while (i == _currentIndex) {
        i = _random.nextInt(quotes.length);
      }
      _currentIndex = i;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          "Random Quote Generator",
          style: TextStyle(color: Colors.white),
        ),
      ),
      backgroundColor: Colors.white12,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "\"${quotes[_currentIndex]['quote']}\"",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "-${quotes[_currentIndex]['author']}",
                style: TextStyle(color: Colors.grey[300], fontSize: 18),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.grey[300],
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 25),
                ),
                // onPressed: () => print(
                //   "--------------------Button pressed!---------------------",
                // ),
                onPressed: _inspireMe,
                child: Text("Inspire me"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
