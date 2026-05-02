import 'package:demo/todo/data/repository/todos_api.dart';
import 'package:demo/todo/domain/todo.dart';

abstract class TodoRepoInterface {
  Stream<List<Todo>> fetchAllTodo();
  Future<void> saveTodo(Todo todo);
  Future<void> markCompleted(int id);
  void markAllCompleted();
  Future<void> onEdit(Todo item);
  void deleteTodo(int id);
  void onClearAllCompleted();
}

class TodoRepo implements TodoRepoInterface {
  TodoRepo({required this.todoApi});
  final TodosApi todoApi;

  @override
  void deleteTodo(int id) {
    todoApi.deleteTodo(id);
  }

  @override
  Stream<List<Todo>> fetchAllTodo() {
    return todoApi.fetchAllTodo();
  }

  @override
  void markAllCompleted() {
    todoApi.markAllCompleted();
  }

  @override
  Future<void> markCompleted(int id) async {
    todoApi.markCompleted(id);
  }

  @override
  void onClearAllCompleted() {
    todoApi.onClearAllCompleted();
  }

  @override
  Future<void> onEdit(Todo item) async {
    todoApi.onEdit(item);
  }

  @override
  Future<void> saveTodo(Todo todo) async {
    todoApi.saveTodo(todo);
  }
}
