import 'package:flutter/material.dart';

class Circle extends StatelessWidget {
  const Circle({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: 300,
          height: 300,
          decoration: BoxDecoration(
            color: Colors.transparent,
            //color: Colors.yellow[100],
            shape: BoxShape.circle,
            border: Border.all(color: Colors.orange, width: 10.0),
          ),
          alignment: Alignment.center,
          child: Text(
            'H',
            style: TextStyle(fontSize: 200.0, color: Colors.orange),
          ),
        ),
      ),
    );
  }
}
