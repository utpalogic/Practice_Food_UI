import 'package:flutter/material.dart';
import 'package:internship/todo_model.dart';
import 'package:internship/todoapp/todo_model.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

class TodoForm extends StatefulWidget {
  //If null then the this form is used to add new task,
  //if not null then data we have is updated through this form.
  final Function(Todo task)? onUpdate;
  final Todo? task;
  const TodoForm({super.key, this.task, this.onUpdate});

  @override
  State<TodoForm> createState() => _TodoFormState();
}

class _TodoFormState extends State<TodoForm> {
  final uuid = Uuid();
  final formKey = GlobalKey<FormState>();
  late Todo task = widget.task ?? Todo(userId: 5, completed: false, todo: "");
  late final TextEditingController controller = TextEditingController(
    text: task.todo,
  );
  //DateTime? selectedDateTime;

  Future<DateTime?> pickDate(BuildContext context) async {
    final DateTime now = DateTime.now();
    return await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 5),
    );
  }

  Future<TimeOfDay?> pickTime(BuildContext context) async {
    final TimeOfDay now = TimeOfDay.now();
    final TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: now,
    );
    return time;
  }

  // void initState() {
  //   super.initState();
  //   {
  //     task =
  //         widget.task ?? Todo(id: uuid.v4(), title: " ", date: DateTime.now());
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            spacing: 20,
            children: [
              TextFormField(
                controller: controller,
                onSaved: (newValue) {
                  task = task.copyWith(todo: newValue);
                },
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: taskValidator,

                // onFieldSubmitted: (value) async {
                //   if (taskValidator(value) == null) {
                //     final selectedDate = await pickDate(context);
                //     if (selectedDate != null) {
                //       final now = DateTime.now();
                //       final finalDateTime = DateTime(
                //         selectedDate.year,
                //         selectedDate.month,
                //         selectedDate.day,
                //         now.hour,
                //         now.minute,
                //       );
                //       //addTask(value, finalDateTime);
                //     }
                //   }
                // },
                decoration: const InputDecoration(
                  hintText: "What are you planning?",
                ),
              ),

              // InkWell(
              //   onTap: () async {
              //     final date = await pickDate(context);
              //     if (date != null) {
              //       setState(() {
              //         task = task.copyWith(
              //           date: task.date.copyWith(
              //             year: date.year,
              //             month: date.month,
              //             day: date.day,
              //           ),
              //         );
              //       });
              //     }
              //   },
              //   child: Text(DateFormat("MMM dd, yyyy").format(task.date)),
              // ),
              // InkWell(
              //   onTap: () async {
              //     final time = await pickTime(context);
              //     if (time != null) {
              //       setState(() {
              //         task = task.copyWith(
              //           date: task.date.copyWith(
              //             hour: time.hour,
              //             minute: time.minute,
              //           ),
              //         );
              //       });
              //     }
              //   },
              //   child: Text(DateFormat("hh:mm a").format(task.date)),
              // ),
              ElevatedButton.icon(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    formKey.currentState!.save();
                    if (widget.onUpdate != null) {
                      widget.onUpdate!(task);
                      formKey.currentState!.reset();
                      Navigator.pop(context);
                    }
                  }
                },
                label: Text(widget.task == null ? "Add" : "Save"),
                icon: Icon(Icons.add),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String? taskValidator(String? value) {
    if (value == null || value.trim().isEmpty)
      return "Todo should not be empty";
    String cleanedValue = value.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (cleanedValue.length < 4)
      return "Todo should be at least 4 characters long";
    if (cleanedValue.split(' ').length > 3) return "Only 3 words are allowed";
    return null;
  }
}
