import 'package:demo/todo/domain/todo.dart';
import 'package:demo/todo/presentation/bloc/todo_state.dart';

class TodoEvent {}

class TodoSubscriptionRequested extends TodoEvent {}

class OnAddTodo extends TodoEvent {
  Todo todo;
  OnAddTodo({required this.todo});
}

class OnEditTodo extends TodoEvent {
  final Todo todo;

  OnEditTodo({required this.todo});
}

class OnFilterSelected extends TodoEvent {
  final Filter filter;
  OnFilterSelected({required this.filter});
}

class MarkCompleted extends TodoEvent {
  int id;
  MarkCompleted({required this.id});
}

class OnDelete extends TodoEvent {
  Todo todo;
  OnDelete({required this.todo});
}

class MarkAllCompleted extends TodoEvent {}

class ClearAllCompleted extends TodoEvent {}
