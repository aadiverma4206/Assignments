import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AddQuotePage extends StatefulWidget {
  const AddQuotePage({super.key});

  @override
  State<AddQuotePage> createState() => _AddQuotePageState();
}

class _AddQuotePageState extends State<AddQuotePage> {

  final titleController = TextEditingController();
  final subtitleController = TextEditingController();

  void saveData() {
    if (titleController.text.isEmpty ||
        subtitleController.text.isEmpty) {
      return;
    }

    final newData = {
      "title": titleController.text,
      "subtitle": subtitleController.text,
      "date": DateFormat('dd/MM/yyyy').format(DateTime.now()),
    };

    Navigator.pop(context, newData);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Thought")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: "Title",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: subtitleController,
              decoration: const InputDecoration(
                labelText: "Subtitle",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: saveData,
              child: const Text("Save"),
            )
          ],
        ),
      ),
    );
  }
}