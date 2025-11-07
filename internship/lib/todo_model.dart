class Task {
  //final String id;
  final String title;
  final DateTime date;
  final bool done;
  const Task({
    //required this.id,
    required this.title,
    required this.date,
    this.done = false,
  });

  Task copyWith({String? title, DateTime? date, bool? done}) {
    return Task(
      //id: id,
      title: title ?? this.title,
      date: date ?? this.date,
      done: done ?? this.done,
    );
  }
}
