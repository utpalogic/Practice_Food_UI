import 'dart:math';
import 'package:flutter/material.dart';
import 'package:internship/practice/person.dart';
import 'package:internship/practice/person_screen.dart';

class Picker extends StatefulWidget {
  final String label;
  const Picker({super.key, this.label = "Person"});

  @override
  State<Picker> createState() => _PickerState();
}

class _PickerState extends State<Picker> {
  final List<Person> persons = [];
  Person? selectedPerson;

  void addPerson(Person person) {
    setState(() {
      persons.add(person);
    });
  }

  void pickRandomPerson() {
    if (persons.isEmpty) return;
    persons.shuffle();
    final random = Random();
    setState(() {
      selectedPerson = persons[random.nextInt(persons.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      // appBar: AppBar(title: const Text("Person Picker")),
      body: Container(
        decoration: BoxDecoration(border: Border.all()),
        margin: EdgeInsets.all(2),
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (selectedPerson != null)
              Text(
                "Selected: ${selectedPerson!.name}",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              )
            else
              Text(
                "Press 'Pick Random' to select a ${widget.label}",
                style: TextStyle(fontSize: 20),
              ),
            const SizedBox(height: 20),
            Row(
              spacing: 30,
              children: [
                ElevatedButton(
                  onPressed: pickRandomPerson,
                  child: const Text("Pick Random"),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () async {
                    final newPerson = await Navigator.push<Person>(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const PersonScreen(),
                      ),
                    );
                    if (newPerson != null) addPerson(newPerson);
                  },
                  child: Text("Add ${widget.label}"),
                ),
              ],
            ),

            Text("${widget.label} List:", style: TextStyle(fontSize: 20)),
            const SizedBox(height: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: persons
                  .map(
                    (p) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Text(p.name, style: const TextStyle(fontSize: 18)),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
