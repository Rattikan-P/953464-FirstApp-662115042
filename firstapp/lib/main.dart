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
  //variable

  @override
  Widget build(BuildContext context) {
    return Text("Hello World");
    //return Scaffold title and body
}
}
