import 'dart:convert';

import 'package:demo/todo/core/shared_preference.dart';
import 'package:demo/todo/data/repository/todo_repo_imp.dart';
import 'package:demo/todo/domain/todo.dart';
import 'package:rxdart/rxdart.dart';

class TodosApi implements TodoRepoInterface {
  Preference sharedPreference;

  TodosApi({required this.sharedPreference}) {
    init();
  }
  late final _todoStreamController = BehaviorSubject<List<Todo>>.seeded(
    const [],
  );

  void init() {
    String? listString = sharedPreference.getString();
    List<Todo>? todoList = [];
    if (listString != null) {
      print(jsonDecode(listString!));
      List json = jsonDecode(listString!);
      todoList = json.map((e) => Todo.fromJson(e)).toList();
    }
    _todoStreamController.add(todoList!);
  }

  @override
  void deleteTodo(int id) {
    final todoList = [..._todoStreamController.value];
    todoList.removeWhere((e) => e.id == id);
    _todoStreamController.add(todoList);
    sharedPreference.setString(jsonEncode(todoList));
  }

  @override
  Future<void> markCompleted(int id) async {
    // List<Todo> todoList = _todoStreamController.value;
    final todoList = [..._todoStreamController.value];
    Todo item = todoList.firstWhere((e) => e.id == id);
    item.isCompleted = true;
    todoList.forEach((e) {
      if (e.id == id) {
        e.isCompleted = true;
      }
    });
    _todoStreamController.add(todoList);
    sharedPreference.setString(jsonEncode(todoList));
  }

  @override
  Future<void> saveTodo(Todo todo) async {
    // List<Todo> todoList = _todoStreamController.value;
    final todoList = [..._todoStreamController.value];
    todoList.add(todo);
    _todoStreamController.add(todoList);
    sharedPreference.setString(jsonEncode(todoList));
  }

  @override
  Stream<List<Todo>> fetchAllTodo() {
    return _todoStreamController.asBroadcastStream();
  }

  @override
  Future<void> onEdit(Todo item) async {
    final todoList = [..._todoStreamController.value];
    int idx = todoList.indexWhere((e) => e.id == item.id);
    todoList.remove(todoList[idx]);
    todoList.insert(idx, item);
    _todoStreamController.add(todoList);
    sharedPreference.setString(jsonEncode(todoList));
  }

  @override
  void markAllCompleted() {
    final todoList = [..._todoStreamController.value];
    todoList.forEach((e) => e.isCompleted = true);
    _todoStreamController.add(todoList);
    sharedPreference.setString(jsonEncode(todoList));
  }

  @override
  void onClearAllCompleted() {
    final todoList = [..._todoStreamController.value];
    todoList.removeWhere((e) => e.isCompleted = true);
    _todoStreamController.add(todoList);
    sharedPreference.setString(jsonEncode(todoList));
  }
}
