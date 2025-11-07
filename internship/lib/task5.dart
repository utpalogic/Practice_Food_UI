import 'package:flutter/material.dart';

class Task5 extends StatelessWidget {
  const Task5({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          color: Colors.red,
          // //gradient: LinearGradient(
          //   colors: [
          //     Color.fromARGB(255, 128, 158, 241),
          //     Color.fromARGB(255, 144, 131, 213),
          //   ],
          //   begin: Alignment.topCenter,
          //   end: Alignment.bottomCenter,
        ),
        child: Center(
          child: Container(
            width: 500,
            height: 600,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.0),
                width: 2,
              ),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.white.withValues(alpha: 0.1),
                  Colors.white.withValues(alpha: 1.0),
                ],
              ),
            ),
            child: const Padding(
              padding: EdgeInsets.all(50),
              child: Align(
                alignment: Alignment.center,
                child: Text(
                  "Kota Bandung",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
