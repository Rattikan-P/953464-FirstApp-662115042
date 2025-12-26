import 'package:flutter/material.dart';

class DetailsPage extends StatefulWidget {
  // const DetailsPage({super.key});
  final v1, v2, v3, v4;
  const DetailsPage(this.v1, this.v2, this.v3, this.v4);

  @override
  _DetailsPageState createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  var _v1, _v2, _v3, _v4;
  @override
  void initState(){
    // TODO: implement initState
    super.initState();
    _v1 = widget.v1;
    _v2 = widget.v2;
    _v3 = widget.v3;
    _v4 = widget.v4;
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(title: Text("Details"), backgroundColor: Theme.of(context).colorScheme.inversePrimary,),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: [
            Text(_v1, style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),),
            const SizedBox(height: 10),
            Text(_v2, style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic),),
            const SizedBox(height: 15),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(_v3, fit: BoxFit.cover),
            ),
            const SizedBox(height: 15),
            Text(_v4, style: TextStyle(fontSize: 14),),],
        ),
      )
    );
  }
}