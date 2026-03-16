import 'package:flutter/material.dart';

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
        title: Text("Dashboard"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 5,
        toolbarHeight: 70,
        actions: [
          IconButton(icon: Icon(Icons.notifications), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Container(
                height: 100,
                color: Colors.blue,
                child: Center(
                  child: Text(
                    "Flutter UI",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Container(
                height: 100,
                color: Colors.blue,
                child: Center(
                  child: Text(
                    "Flutter UI",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Container(
                height: 100,
                color: Colors.blue,
                child: Center(
                  child: Text(
                    "Flutter UI",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Container(
                height: 100,
                color: Colors.blue,
                child: Center(
                  child: Text(
                    "Flutter UI",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Container(
                height: 100,
                color: Colors.blue,
                child: Center(
                  child: Text(
                    "Flutter UI",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Container(
                height: 100,
                color: Colors.blue,
                child: Center(
                  child: Text(
                    "Flutter UI",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Container(
                height: 100,
                color: Colors.blue,
                child: Center(
                  child: Text(
                    "Flutter UI",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Container(
                height: 100,
                color: Colors.blue,
                child: Center(
                  child: Text(
                    "Flutter UI",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Container(
                height: 100,
                color: Colors.blue,
                child: Center(
                  child: Text(
                    "Flutter UI",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Container(
                height: 100,
                color: Colors.blue,
                child: Center(
                  child: Text(
                    "Flutter UI",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Container(
                height: 100,
                color: Colors.blue,
                child: Center(
                  child: Text(
                    "Flutter UI",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Container(
                height: 100,
                color: Colors.blue,
                child: Center(
                  child: Text(
                    "Flutter UI",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}


//___________________________________________________________________________________________________________________________________________________
// import 'package:flutter/material.dart';
// import 'package:flutter_project/pages/journal.dart';
//
// class Practice extends StatefulWidget {
//   const Practice({super.key});
//
//   @override
//   State<Practice> createState() => _PracticeState();
// }
//
// class _PracticeState extends State<Practice> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("WhatsApp", style: TextStyle(color: Colors.white)),
//         centerTitle: true,
//         backgroundColor: Colors.teal,
//         leading: IconButton(
//           onPressed: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => Home1()),
//             );
//           },
//           icon: Icon(Icons.message),
//         ),
//       ),
//     );
//   }
// }
//_______1
// __________________________________________________________________________________________________________________________________________
