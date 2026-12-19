import "package:flutter/material.dart";

import "modul_3/modul_03_app.dart";
import "modul_2/modul_02_app.dart";
import "modul_5/modul_05_app.dart";
import "modul_1/profile_screen.dart";
import "modul_7/modul_07_app.dart";

void main() {
  runApp(const Modul05App());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomeScreen());
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Kelas TRPL 2B Gila')),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Selamat Sore'),
          Text('Lagi ngantuk'),
          Text('Pulang yuk!'),
        ],
      ),
    );
  }
}
