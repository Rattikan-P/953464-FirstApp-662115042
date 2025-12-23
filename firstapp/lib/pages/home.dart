import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),

      child: ListView(
        children: [
          MyBox("What is a computer?", 
          "A computer is an electronic device that manipulates information, or data. It has the ability to store, retrieve, and process data.",
          "https://images.pexels.com/photos/1556654/pexels-photo-1556654.jpeg"),
          SizedBox(height: 20,),
          MyBox("What is Flutter", 
          "Flutter is an open source framework for building beautiful, natively compiled, multi-platform applications from a single codebase.",
          "https://images.pexels.com/photos/756686/pexels-photo-756686.jpeg"),
          SizedBox(height: 20,),
          MyBox("What is Dart?", 
          "Dart is a programming language, and Flutter is a framework within which it is used.",
          "https://images.pexels.com/photos/748648/pexels-photo-748648.jpeg"),
        ],
      ),
    );
  }
  Widget MyBox(String title, String subtitle, String img_url) {
      return Container(
        padding: EdgeInsets.all(24),
        height: 190,
        decoration: BoxDecoration(
          color: Colors.redAccent[100],
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(image: NetworkImage("https://images.pexels.com/photos/756686/pexels-photo-756686.jpeg"),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.5), BlendMode.darken)),
        ),
        child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
            title,
            style: TextStyle(
              fontSize: 25,
              color: Colors.white,
              fontWeight: FontWeight.bold),),
            SizedBox(height: 15,),
            Text(
            subtitle,
            style: TextStyle(
              fontSize: 15,
              color: Colors.white,),),
            SizedBox(height: 15,),
            TextButton(onPressed: () {}, 
              child: Text("read more"))
          ],
        ),
      );
    }
}