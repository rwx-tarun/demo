import 'dart:async';

import 'package:demo/todo/data/repository/todo_repo_imp.dart';
import 'package:demo/todo/domain/todo.dart';
import 'package:demo/todo/presentation/bloc/todo_event.dart';
import 'package:demo/todo/presentation/bloc/todo_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TodoRepoInterface _todoRepoInterface;

  TodoBloc({required TodoRepoInterface todoRepoInterface})
    : _todoRepoInterface = todoRepoInterface,
      super(
        TodoState(listTodo: [], status: Status.initial, filter: Filter.showAll),
      ) {
    on<TodoSubscriptionRequested>(_onSubscriptionRequested);
    on<OnAddTodo>(_onAddTodo);
    on<OnEditTodo>(_onEditTodo);
    on<OnDelete>(_onDelete);
    on<MarkCompleted>(_onMarkCompleted);
    on<MarkAllCompleted>(_onMarkAllCompleted);
    on<ClearAllCompleted>(_onClearAllCompleted);
    on<OnFilterSelected>(_onFilterSelected);
  }
  Future<void> _onSubscriptionRequested(
    TodoSubscriptionRequested event,
    Emitter<TodoState> emit,
  ) async {
    await emit.forEach<List<Todo>>(
      _todoRepoInterface.fetchAllTodo(),
      onData: (todos) =>
          state.copyWith(status: Status.success, listTodo: todos),
      onError: (_, _) => state.copyWith(status: Status.error),
    );
  }

  Future<void> _onAddTodo(OnAddTodo event, Emitter<TodoState> emit) async {
    try {
      await _todoRepoInterface.saveTodo(event.todo);
    } catch (e) {
      emit(state.copyWith(status: Status.error));
    }
  }

  Future<void> _onEditTodo(OnEditTodo event, Emitter<TodoState> emit) async {
    _todoRepoInterface.onEdit(event.todo);
    // state.copyWith(listTodo: );
  }

  Future<void> _onDelete(OnDelete event, Emitter<TodoState> emit) async {
    _todoRepoInterface.deleteTodo(event.todo.id);
    emit(state.copyWith(lastDeleted: event.todo));
  }

  Future<void> _onMarkCompleted(
    MarkCompleted event,
    Emitter<TodoState> emit,
  ) async {
    _todoRepoInterface.markCompleted(event.id);
  }

  Future<void> _onMarkAllCompleted(
    MarkAllCompleted event,
    Emitter<TodoState> emit,
  ) async {
    _todoRepoInterface.markAllCompleted();
  }

  Future<void> _onClearAllCompleted(
    ClearAllCompleted event,
    Emitter<TodoState> emit,
  ) async {
    _todoRepoInterface.onClearAllCompleted();
  }

  void _onFilterSelected(OnFilterSelected event, Emitter<TodoState> emit) {
    emit(state.copyWith(filter: event.filter));
  }
}
