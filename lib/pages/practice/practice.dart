import 'package:flutter/material.dart';
import 'package:flutter_project/data/data.dart';
import 'package:flutter_project/pages/journal.dart';
import 'package:flutter_project/widget/add_entry_bottom_sheet.dart';
import 'package:flutter_project/widget/jounaral_entry_card.dart';

class Practice extends StatefulWidget {
  const Practice({super.key});

  @override
  State<Practice> createState() => _PracticeState();
}

class _PracticeState extends State<Practice> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("WhatsApp", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.teal,
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Home1()),
            );
          },
          icon: Icon(Icons.message),
        ),
      ),

      body: ListView.builder(
        itemCount: listOfEntry.length,
        itemBuilder: (context, index) {
          return JounaralEntryCard(
            entry:listOfEntry[index],
          );

          // ListTile(
          //   leading: CircleAvatar(
          //     backgroundImage: AssetImage("images/rani46.jpg"),
          //   ),
          //   title: Text("NCC Commander", style: TextStyle(fontSize: 20)),
          //   subtitle: Text(
          //     ":ghar par nahi hu bhai",
          //     style: TextStyle(fontSize: 14),
          //   ),
          //
          //   trailing: Icon(Icons.arrow_forward),
          // );
        },
        //
        // children: [
        //
        //   ListTile(
        //     leading:CircleAvatar(
        //       backgroundImage: AssetImage("images/rani46.jpg"),
        //     ),
        //     title: Text("NCC Commander", style: TextStyle(fontSize: 20)),
        //     subtitle: Text(
        //       ":ghar par nahi hu bhai",
        //       style: TextStyle(fontSize: 14),
        //     ),
        //
        //     trailing: Icon(Icons.arrow_forward), ),
        //
        // ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {

          final newEntry = await showModalBottomSheet(
            context: context,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(20),
              ),
            ),
            isScrollControlled: true,
            builder: (context) {
              return const AddEntryBottomSheet();
            },
          );

          if (newEntry != null) {
            setState(() {
              listOfEntry.add(newEntry);
            });
          }
        },
        foregroundColor: Colors.red,
        splashColor: Colors.red,
        backgroundColor: Colors.amber,
        child: const Icon(Icons.add_circle),
      ),
    );
  }
}
