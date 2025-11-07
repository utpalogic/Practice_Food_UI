import 'package:flutter/material.dart';

class Task4 extends StatelessWidget {
  const Task4({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 33, 33, 49),
      appBar: AppBar(backgroundColor: Colors.black, title: Text('Challenge')),
      body: Center(
        child: Container(
          width: 250,
          height: 120,
          padding: EdgeInsets.only(top: 40.0, left: 20.0),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.red, Colors.orange],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: const Color.fromARGB(255, 9, 7, 11),
                offset: Offset(-6, 6),
                spreadRadius: 0,
                blurRadius: 12,
              ),
            ],
          ),
          child: Text(
            'Challenge',
            style: TextStyle(
              fontSize: 30,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.w100,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
