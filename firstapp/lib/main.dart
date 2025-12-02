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
  var price = TextEditingController();
  var amount = TextEditingController();
  var change = TextEditingController();
  double _total = 0;
  double _change = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text("Change Calculation", style: TextStyle(fontFamily: "maa",
            fontSize: 50, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.blue, backgroundColor: const Color.fromARGB(255, 171, 220, 245)),),
            Image.asset("assets/snowman.png", height: 240,),
            Image.network("https://media3.giphy.com/media/v1.Y2lkPTZjMDliOTUyYXUxY3o4czAwenI1eTF4Z3ZpYnVtYXFvdG5oN3M2OXplb2xudXh5ZSZlcD12MV9zdGlja2Vyc19zZWFyY2gmY3Q9cw/cCOVfFwDI3awdse5A3/200.gif", height: 60,),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: priceTextField(),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: amountTextField(),
            ),
            // SizedBox(height: 16),
            calculateButton(),
            showTotalText(),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: receiveMoneyTextField(),
            ),
            changeCalculateButton(),
            showChangeText(),
          ],
        ),
      ),
    );
  }

  Widget priceTextField() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: price,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          labelText: "price per item",
        ),
        keyboardType: TextInputType.numberWithOptions(),
      ),
    );
  }

  Widget amountTextField() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: amount,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          labelText: "amount of items",
        ),
        keyboardType: TextInputType.numberWithOptions(),
      ),
    );
  }

  Widget calculateButton() {
    return ElevatedButton(onPressed: () {
      if (price.text.isNotEmpty && amount.text.isNotEmpty) {
        setState(() {
          _total = double.parse(price.text) * double.parse(amount.text);
        });
      }
    }, child: Text("Calculate Total"));
  }

  Widget showTotalText() {
    return Text("Total $_total : Bath");
  }

  Widget receiveMoneyTextField() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: change,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          labelText: "get money"
        ),
        keyboardType: TextInputType.numberWithOptions(),
      ),
    );
  }

  Widget changeCalculateButton() {
  return ElevatedButton(onPressed: () {
      if (change.text.isNotEmpty) {
        double inputMoney = double.parse(change.text);
        
        if (inputMoney < _total) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("money is not enough"))
          );
        } else {
          setState(() {
            _change = inputMoney - _total;
          });
        }
      }
    },
    child: Text("Change Calculate"),
  );
}

  Widget showChangeText() {
    return Text("Change $_change : Bath");
  }
}
