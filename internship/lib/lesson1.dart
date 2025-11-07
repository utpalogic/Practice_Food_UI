import 'package:flutter/material.dart';

class Lesson1 extends StatelessWidget {
  const Lesson1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('This is lesson 1'),
        backgroundColor: Colors.deepPurpleAccent,
        foregroundColor: Colors.pink,
        shadowColor: Colors.deepPurpleAccent,
      ),
      body: Center(
        child: Container(
          width: 250,
          height: 150,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.red,
                Colors.green,
                Colors.lightBlueAccent,
                Colors.deepOrange,
                Colors.yellowAccent,
              ],
              begin: Alignment.bottomCenter,
              end: Alignment.centerLeft,
            ),
            borderRadius: BorderRadius.circular(90),
          ),
          child: Text(
            "This is Lesson 1",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
