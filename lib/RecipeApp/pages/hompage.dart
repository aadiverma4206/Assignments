import 'package:flutter/material.dart';
import 'package:flutter_project/RecipeApp/pages/front_page.dart';
import 'package:flutter_project/RecipeApp/pages/screen/faverate_screen.dart';
import 'package:flutter_project/pages/Login_registerPage/login.dart';

class Hompage12 extends StatefulWidget {
  const Hompage12({super.key});

  @override
  State<Hompage12> createState() => _Hompage12State();
}

class _Hompage12State extends State<Hompage12> {
  final List<Widget> _screens = [FrontPage(), FaverateScreen(), Login()];
   int _selectedindex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: _screens[_selectedindex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedindex,
        onTap: (index) {
          setState(() {
            _selectedindex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle),
            label: "categaries",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "love"),
          BottomNavigationBarItem(icon: Icon(Icons.add_circle), label: "add"),
        ],
      ),
    );
  }
}
