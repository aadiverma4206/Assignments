import 'package:flutter/material.dart';
import 'dart:math';

class Practice3 extends StatefulWidget {
  const Practice3({super.key});

  @override
  State<Practice3> createState() => _Practice3State();
}

class _Practice3State extends State<Practice3> {

  List<Map<String, String>> quotes = [
    {"quote": "Do or Die", "auth": "Unknown"},
    {"quote": "Stay hungry, stay foolish", "auth": "Steve Jobs"},
    {"quote": "Dream big and dare to fail", "auth": "Norman Vaughan"},
    {"quote": "Be yourself; everyone else is taken", "auth": "Oscar Wilde"},
    {"quote": "Believe you can and you're halfway there", "auth": "Theodore Roosevelt"},
    {"quote": "Success is not final, failure is not fatal", "auth": "Winston Churchill"},
    {"quote": "Hard work beats talent", "auth": "Tim Notke"},
    {"quote": "Do or Die", "auth": "Unknown"},
    {"quote": "Stay hungry, stay foolish", "auth": "Steve Jobs"},
    {"quote": "Dream big and dare to fail", "auth": "Norman Vaughan"},
    {"quote": "Be yourself; everyone else is taken", "auth": "Oscar Wilde"},
    {"quote": "Believe you can and you're halfway there", "auth": "Theodore Roosevelt"},
    {"quote": "Success is not final, failure is not fatal", "auth": "Winston Churchill"},
    {"quote": "Hard work beats talent", "auth": "Tim Notke"},
    {"quote": "Do or Die", "auth": "Unknown"},
    {"quote": "Stay hungry, stay foolish", "auth": "Steve Jobs"},
    {"quote": "Dream big and dare to fail", "auth": "Norman Vaughan"},
    {"quote": "Be yourself; everyone else is taken", "auth": "Oscar Wilde"},
    {"quote": "Believe you can and you're halfway there", "auth": "Theodore Roosevelt"},
    {"quote": "Success is not final, failure is not fatal", "auth": "Winston Churchill"},
    {"quote": "Hard work beats talent", "auth": "Tim Notke"},
    {"quote": "Do or Die", "auth": "Unknown"},
    {"quote": "Stay hungry, stay foolish", "auth": "Steve Jobs"},
    {"quote": "Dream big and dare to fail", "auth": "Norman Vaughan"},
    {"quote": "Be yourself; everyone else is taken", "auth": "Oscar Wilde"},
    {"quote": "Believe you can and you're halfway there", "auth": "Theodore Roosevelt"},
    {"quote": "Success is not final, failure is not fatal", "auth": "Winston Churchill"},
    {"quote": "Hard work beats talent", "auth": "Tim Notke"},
    {"quote": "Do or Die", "auth": "Unknown"},
    {"quote": "Stay hungry, stay foolish", "auth": "Steve Jobs"},
    {"quote": "Dream big and dare to fail", "auth": "Norman Vaughan"},
    {"quote": "Be yourself; everyone else is taken", "auth": "Oscar Wilde"},
    {"quote": "Believe you can and you're halfway there", "auth": "Theodore Roosevelt"},
    {"quote": "Success is not final, failure is not fatal", "auth": "Winston Churchill"},
    {"quote": "Hard work beats talent", "auth": "Tim Notke"},
  ];

  int currentIndex = 0;
  final Random random = Random();

  void changeQuote() {
    setState(() {
      currentIndex = random.nextInt(quotes.length);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          "Random Quote Generator",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              /// 🔥 QUOTE TEXT
              Text(
                quotes[currentIndex]["quote"]!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontStyle: FontStyle.italic,
                ),
              ),

              const SizedBox(height: 20),

              /// 🔥 AUTHOR
              Text(
                "- ${quotes[currentIndex]["auth"]!}",
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 40),

              /// 🔥 BUTTON
              ElevatedButton(
                onPressed: changeQuote,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 30, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  "Inspire Me",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: ElevatedButton(
          onPressed: (){}, child: Icon(Icons.add)),
    );
  }
}