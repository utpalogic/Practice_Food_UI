import 'package:flutter/material.dart';

class Task3 extends StatelessWidget {
  const Task3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Challenge'), backgroundColor: Colors.blue),
      body: Container(
        margin: EdgeInsets.all(40),
        width: 400,
        height: 110,
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.horizontal(
            left: Radius.circular(90),
            right: Radius.circular(90),
          ),
        ),
        child: Container(
          width: 300,
          height: 110,
          decoration: BoxDecoration(
            color: Colors.lightBlueAccent,
            borderRadius: BorderRadius.horizontal(left: Radius.circular(90)),
          ),
          alignment: Alignment.center,
          child: Text(
            "Challenge",
            style: TextStyle(
              fontSize: 40,
              //fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
