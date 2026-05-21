import 'package:flutter/material.dart';

import 'pages/profile_page.dart';
import 'pages/calculator_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: "Smart Student App",

      theme: ThemeData(

        primarySwatch: Colors.brown,

        scaffoldBackgroundColor:
            const Color(0xffFFF8E7),
      ),

      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {

  const MainPage({super.key});

  @override
  State<MainPage> createState() =>
      _MainPageState();
}

class _MainPageState
    extends State<MainPage> {

  int currentIndex = 0;

  final List<Widget> pages = [

    const ProfilePage(),
    const CalculatorPage(),
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: pages[currentIndex],

      bottomNavigationBar:
          BottomNavigationBar(

        currentIndex: currentIndex,

        selectedItemColor:
            Colors.brown,

        backgroundColor:
            Colors.white,

        onTap: (index) {

          setState(() {

            currentIndex = index;
          });
        },

        items: const [

          BottomNavigationBarItem(

            icon: Icon(Icons.person),

            label: "Profile",
          ),

          BottomNavigationBarItem(

            icon: Icon(Icons.calculate),

            label: "Calculator",
          ),
        ],
      ),
    );
  }
}