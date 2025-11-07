class Person {
  final String name;

  const Person({required this.name});

  Person copyWith({String? name}) {
    return Person(name: name ?? this.name);
  }
}
