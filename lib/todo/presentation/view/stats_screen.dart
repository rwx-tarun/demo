import 'package:demo/todo/presentation/bloc/todo_bloc.dart';
import 'package:demo/todo/presentation/bloc/todo_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: BlocBuilder<TodoBloc, TodoState>(
          builder: (context, state) {

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Total Todos: ${state.completed}"),
                Text("Completed: ${state.total}"),
                Text("Pending: ${state.pending}"),
              ],
            );
          },
        ),
      ),
    );
  }
}
