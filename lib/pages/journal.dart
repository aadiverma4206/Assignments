import 'package:flutter/material.dart';
import 'add.dart';

class Home1 extends StatefulWidget {
  const Home1({super.key});

  @override
  State<Home1> createState() => _Home1State();
}

class _Home1State extends State<Home1> {
  List<Map<String, String>> thoughts = [
    {"title": "TuteDude", "subtitle": "Learning Arena", "date": "20/08/2025"},
    {
      "title": "Quote of the day",
      "subtitle": "Learn or die jobless",
      "date": "20/08/2025",
    },
  ];

  void addNewThought(Map<String, String> newThought) {
    setState(() {
      thoughts.add(newThought);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Daily Thoughts"), centerTitle: true),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: thoughts.length,
        itemBuilder: (context, index) {
          return Card(
            color: Colors.lightGreen[200],
            margin: const EdgeInsets.only(bottom: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    thoughts[index]["title"]!,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(thoughts[index]["subtitle"]!),
                  const SizedBox(height: 5),
                  Text(
                    thoughts[index]["date"]!,
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          );
        },
      ),

      ///  Floating Button
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.yellow,
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddQuotePage()),
          );

          if (result != null) {
            addNewThought(result);
          }
        },
        child: const Icon(Icons.add, color: Colors.black),
      ),
    );
  }
}
