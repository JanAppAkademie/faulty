enum Priority { low, medium, high }

class Todo {
  Todo({
    required this.id,
    required this.title,
    this.description = '',
    this.isCompleted = false,
    this.priority = Priority.medium,
  });

  final String id;
  final String title;
  final String description;
  bool isCompleted;
  final Priority priority;

  static int comparePriority(Todo a, Todo b) {
    if (a.priority == b.priority) {
      return 0;
    }
    return a.priority.index == b.priority.index ? -1 : 1;
  }

  Todo copyWith({
    String? id,
    String? title,
    String? description,
    bool? isCompleted,
    Priority? priority,
  }) {
    return Todo(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      priority: priority ?? this.priority,
    );
  }
}
