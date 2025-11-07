import 'package:flutter/material.dart';

class Lesson2 extends StatelessWidget {
  const Lesson2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome to lesson 2'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Container(
        width: 400,
        height: 200,
        margin: EdgeInsets.all(30),
        padding: EdgeInsets.all(50),
        foregroundDecoration: BoxDecoration(
          color: Colors.blue,
          boxShadow: [
            BoxShadow(
              color: Colors.red,
              spreadRadius: 5,
              blurRadius: 8,
              offset: Offset(4, 4),
            ),
          ],
        ),
        decoration: BoxDecoration(
          color: Colors.teal[100],
          shape: BoxShape.rectangle,
          border: Border.all(color: Colors.teal),
          boxShadow: [
            BoxShadow(
              color: Colors.grey,
              spreadRadius: 5,
              blurRadius: 8,
              offset: Offset(4, 4),
            ),
          ],
        ),
        child: Text(
          "Hello from Lesson 2",
          style: TextStyle(
            color: Colors.blue,
            fontSize: 25.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
