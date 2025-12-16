import 'package:firstapp/pages/calc.dart';
import 'package:firstapp/pages/contact.dart';
import 'package:firstapp/pages/home.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rattikan Shop',
      theme: ThemeData(
        // This is the theme of your application.
        
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(255, 231, 109, 109),
        ),
      ),
      home: const MyHomePage(title: 'Rattikan Shop'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _currentIndex = 0;
  final tabs = [HomePage(), CalculatePage(),ContactPage()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: tabs[_currentIndex],bottomNavigationBar:
      BottomNavigationBar(currentIndex: _currentIndex,
      items: [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.calculate), label: "Calculation"),
        BottomNavigationBarItem(icon: Icon(Icons.contact_page), label: "Contact")
      ],
      onTap: (index){
        setState(() {
          print(index);
          _currentIndex = index;
        });
      }),
    );
}
}
