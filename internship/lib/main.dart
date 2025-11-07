import 'package:flutter/material.dart';
import 'package:internship/Screens/saveScreen.dart';
import 'package:internship/food_Ui.dart';
import 'package:internship/lesson1.dart';
import 'package:internship/lesson2.dart';
import 'package:internship/mortgage/mortgage_ui.dart';
import 'package:internship/practice/person.dart';
import 'package:internship/practice/person_screen.dart';
import 'package:internship/practice/picker.dart';
import 'package:internship/task1.dart';
import 'package:internship/task2.dart';
import 'package:internship/task3.dart';
import 'package:internship/task4.dart';
import 'package:internship/task5.dart';
import 'package:internship/task6.dart';
import 'package:internship/task7.dart';
import 'package:internship/todo_list.dart';
import 'package:internship/topicPicker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        useMaterial3: false,

        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        //colorScheme: ColorScheme.fromSeed(seedColor: Colors.yellowAccent),
      ),
      home: SaveScreen(),
    );
  }
}

class School extends StatelessWidget {
  final String title;
  const School({required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Container(color: Colors.blueAccent, child: Text("Welcome $title")),
    );
  }
}


// class Home extends StatefulWidget {
//   final String title;
//   const Home({required this.title, super.key});

//   @override
//   State<Home> createState() => _HomeState();
// }

// class _HomeState extends State<Home> {
//   @override
//   Widget build(BuildContext context) {
//     return const Placeholder();
//   }
// }

