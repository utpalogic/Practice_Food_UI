import 'package:flutter/material.dart';

class Task2 extends StatelessWidget {
  const Task2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Challenge'), backgroundColor: Colors.blue),

      body: Container(
        //width: 900,
        height: 200,
        decoration: BoxDecoration(
          color: Colors.lightBlue,
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(80)),
          boxShadow: [
            BoxShadow(
              color: Colors.blueGrey.withAlpha(180),
              spreadRadius: 8,
              blurRadius: 12,
              offset: Offset(25, 6),
            ),
          ],
        ),
        alignment: Alignment.center,
        child: Text(
          'I am a header',
          style: TextStyle(fontSize: 50.0, color: Colors.white),
        ),
      ),
    );
  }
}
