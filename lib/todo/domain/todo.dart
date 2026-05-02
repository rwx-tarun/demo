class Todo {
  String title;
  String description;
  bool isCompleted;
  int id;

  Todo({
    required this.description,
    required this.title,
    required this.isCompleted,
    required this.id,
  });

  // FROM JSON
  factory Todo.fromJson(Map<String, dynamic> json) {
    return Todo(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      isCompleted: json['isCompleted'] as bool,
    );
  }

  // TO JSON
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'isCompleted': isCompleted,
      'id': id,
    };
  }

  // COPY WITH
  Todo copyWith({
    String? title,
    String? description,
    bool? isCompleted,
    int? id,
  }) {
    return Todo(
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      id: id ?? this.id,
    );
  }
}
