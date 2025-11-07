import 'package:flutter/material.dart';

class Task6 extends StatelessWidget {
  const Task6({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 224, 194, 221),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 231, 85, 226),
        title: const Text('Bruce Wayne'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        //crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 250,
            height: 120,
            padding: EdgeInsets.all(40),
            decoration: BoxDecoration(
              color: Colors.amber,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Color.fromARGB(255, 9, 7, 11),
                  offset: Offset(-6, 6),
                  spreadRadius: 0,
                  blurRadius: 12,
                ),
              ],
            ),
            child: Text(
              'I',
              style: TextStyle(
                fontSize: 30,
                fontStyle: FontStyle.normal,
                fontWeight: FontWeight.w100,
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(height: 50),
          Container(
            width: 250,
            height: 120,
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(
              color: Colors.redAccent,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Color.fromARGB(255, 9, 7, 11),
                  offset: Offset(-6, 6),
                  spreadRadius: 0,
                  blurRadius: 12,
                ),
              ],
            ),
            child: Text(
              'AM',
              style: TextStyle(
                fontSize: 30,
                fontStyle: FontStyle.normal,
                fontWeight: FontWeight.w100,
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(height: 50),
          Container(
            width: 250,
            height: 120,
            padding: EdgeInsets.all(40),
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Color.fromARGB(255, 9, 7, 11),
                  offset: Offset(-6, 6),
                  spreadRadius: 0,
                  blurRadius: 12,
                ),
              ],
            ),
            child: Text(
              'BATMAN',
              style: TextStyle(
                fontSize: 30,
                fontStyle: FontStyle.normal,
                fontWeight: FontWeight.w100,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
