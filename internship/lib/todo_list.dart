import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:internship/todo_form.dart';
import 'package:internship/todoapp/todo_model.dart';

class TodoList extends StatefulWidget {
  const TodoList({super.key});

  @override
  State<TodoList> createState() => _TodoListState();
}

class _TodoListState extends State<TodoList> {
  final dio = Dio(BaseOptions(baseUrl: "https://dummyjson.com"));

  List<Todo> todos = [];

  Future<void> add(Todo data) async {
    try {
      final response = await dio.post(
        "/todos/add",
        options: Options(headers: {'Content-Type': 'application/json'}),
        data: jsonEncode(data.toJson()),
      );
      setState(() {
        todos.add(data);
      });
    } catch (e) {
      print(e.toString());
    }
  }

  Future<void> fetch() async {
    //setState(() {});

    final response = await dio.get("/todos");
    print(response.data);
    final todoModel = TodoModel.fromJson(response.data);

    setState(() {
      todos = todoModel.todos;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 202, 220, 247),
      body: Center(
        child: Container(
          width: 600,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 224, 227, 230),
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: Color.fromARGB(255, 165, 212, 228),
                offset: Offset(0, 0),
                blurRadius: 4.0,
                spreadRadius: 4.0,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "What's up, Utpala!",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                "Today's Todos",
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 16),

              ElevatedButton(
                onPressed: fetch,
                child: const Text("Fetch Todos"),
              ),

              const SizedBox(height: 12),

              Expanded(
                child: todos.isEmpty
                    ? const Center(child: Text("No todos yet. Click fetch."))
                    : ListView.builder(
                        itemCount: todos.length,
                        itemBuilder: (context, index) {
                          return taskCard(todos[index]);
                        },
                      ),
              ),
              FloatingActionButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TodoForm(
                        onUpdate: (task) async {
                          await add(task);
                        },
                      ),
                    ),
                  );
                },
                child: Icon(Icons.add),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget taskCard(Todo todo) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 102, 159, 224),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Checkbox(value: todo.completed, onChanged: (context) {}),
          Expanded(
            child: Text(todo.todo, style: const TextStyle(color: Colors.white)),
          ),
          Text(
            "User ${todo.userId}",
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
