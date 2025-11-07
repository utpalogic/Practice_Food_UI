import 'package:flutter/material.dart';
import 'package:internship/practice/person.dart';

class PersonScreen extends StatefulWidget {
  const PersonScreen({super.key});

  @override
  State<PersonScreen> createState() => _PersonScreenState();
}

class _PersonScreenState extends State<PersonScreen> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();

  void addName() {
    if (formKey.currentState!.validate()) {
      final person = Person(name: nameController.text.trim());
      Navigator.pop(context, person);
    }
  }

  String? nameValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter a name";
    }
    if (value.trim().length < 2) {
      return "Name must be at leat 3 characters";
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add person")),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(labelText: "Enter the Name"),
                validator: nameValidator,
              ),
              SizedBox(height: 20),
              ElevatedButton(onPressed: addName, child: Text('Save')),
            ],
          ),
        ),
      ),
    );
  }
}
