import 'package:flutter/material.dart';
import 'package:flutter_project/data/jounaral_entry_model.dart';

class JounaralEntryCard extends StatefulWidget {
  final JournalEntry entry;

  const JounaralEntryCard({
    required this.entry,
    super.key,
  });

  @override
  State<JounaralEntryCard> createState() => _JounaralEntryCardState();
}

class _JounaralEntryCardState extends State<JounaralEntryCard> {
  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color.fromARGB(255, 80, 165, 134),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.entry.title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              widget.entry.content,
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 20),
            Text(
              widget.entry.date,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.blueGrey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}