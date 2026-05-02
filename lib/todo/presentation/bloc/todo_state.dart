import 'package:demo/todo/domain/todo.dart';
import 'package:equatable/equatable.dart';

enum Status { loading, success, error, initial }

enum Filter { pending, showCompleted, showAll }

class TodoState extends Equatable {
  List<Todo> listTodo;
  Status status;
  Todo? lastDeleted;
  Filter filter;
  TodoState({
    required this.listTodo,
    required this.status,
    this.lastDeleted,
    required this.filter,
  });

  int get total => listTodo.length;
  int get completed => listTodo.where((e) => e.isCompleted).length;
  int get pending => total - completed;

  List<Todo> get filteredTodos {
    if (filter == Filter.pending) {
      return listTodo.where((e) => e.isCompleted == false).toList();
    } else if (filter == Filter.showCompleted) {
      return listTodo.where((e) => e.isCompleted == true).toList();
    }
    return listTodo;
  }

  TodoState copyWith({
    List<Todo>? listTodo,
    Status? status,
    Todo? lastDeleted,
    Filter? filter,
  }) {
    return TodoState(
      listTodo: listTodo ?? this.listTodo,
      status: status ?? this.status,
      lastDeleted: lastDeleted ?? this.lastDeleted,
      filter: filter ?? this.filter,
    );
  }

  @override
  List<Object?> get props => [listTodo, status, lastDeleted, filter];
}
