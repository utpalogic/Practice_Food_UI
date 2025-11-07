import 'package:flutter/material.dart';
import 'package:internship/practice/picker.dart';

class Topicpicker extends StatelessWidget {
  const Topicpicker({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Expanded(
            child: Column(
              children: [
                Flexible(flex: 1, fit: FlexFit.tight, child: Picker()),
                Flexible(
                  fit: FlexFit.tight,
                  child: SizedBox(height: 100, child: Text("Utpala")),
                ),
                Expanded(flex: 1, child: Picker(label: "Topic")),
              ],
            ),
          ),
          IconButton(onPressed: () {}, icon: Icon(Icons.abc_sharp)),
        ],
      ),
    );
  }
}
