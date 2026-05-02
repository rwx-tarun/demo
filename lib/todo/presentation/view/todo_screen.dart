import 'package:demo/todo/domain/todo.dart';
import 'package:demo/todo/presentation/bloc/todo_bloc.dart';
import 'package:demo/todo/presentation/bloc/todo_state.dart' hide Status;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../infinite_post/post_bloc/post_state.dart' show Status;
import '../bloc/todo_event.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Todos")),
      body: _buildBody(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddEditDialog(null);
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildBody() {
    return MultiBlocListener(
      listeners: [
        BlocListener<TodoBloc, TodoState>(
          listenWhen: (previous, current) => previous.status != current.status,
          listener: (context, state) {
            if (state.status == Status.error) {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(const SnackBar(content: Text("failure")));
            }
          },
        ),

        BlocListener<TodoBloc, TodoState>(
          listenWhen: (previous, current) =>
              previous.lastDeleted != current.lastDeleted,
          listener: (context, state) {
            if (state.lastDeleted != null) {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: const Text("Todo deleted"),
                    action: SnackBarAction(
                      label: "UNDO",
                      onPressed: () {
                        // context.read<TodoBloc>().add(UndoLastDeleted());
                      },
                    ),
                  ),
                );
            }
          },
        ),
      ],
      child: Column(
        children: [
          filterWidget(),
          Expanded(child: todoListView()),
        ],
      ),
    );
  }

  Widget filterWidget() {
    return BlocBuilder<TodoBloc, TodoState>(
      builder: (context, state) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: Filter.values.map((filter) {
            return ChoiceChip(
              label: Text(filter.name),
              selected: state.filter == filter,
              onSelected: (_) {
                context.read<TodoBloc>().add(OnFilterSelected(filter: filter));
              },
            );
          }).toList(),
        );
      },
    );
  }

  Widget todoListView() {
    return BlocBuilder<TodoBloc, TodoState>(
      builder: (context, state) {
        if (Status.loadInitial == state.status) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.listTodo.isEmpty) {
          return const Center(child: Text("No Todos"));
        }

        return ListView.builder(
          itemCount: state.filteredTodos.length,
          itemBuilder: (context, index) {
            final todo = (state.filteredTodos as List)[index];

            return ListTile(
              title: Text(todo.title),
              subtitle: Text(todo.description ?? ""),
              onTap: () {
                _showAddEditDialog(todo);
              },
              leading: Checkbox(
                value: todo.isCompleted,
                onChanged: (_) {
                  context.read<TodoBloc>().add(OnEditTodo(todo: todo));
                },
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () {
                  context.read<TodoBloc>().add(OnDelete(todo: todo));
                },
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _showAddEditDialog(Todo? todo) async {
    final titleController = TextEditingController(text: todo?.title ?? "");
    final descController = TextEditingController(text: todo?.description ?? "");

    final isEdit = todo != null;
    BuildContext ctx = context;
    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(isEdit ? "Edit Todo" : "Add Todo"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: "Title"),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: descController,
                decoration: const InputDecoration(labelText: "Description"),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                final title = titleController.text.trim();
                final desc = descController.text.trim();

                if (title.isEmpty) return;

                if (isEdit) {
                  ctx.read<TodoBloc>().add(
                    OnEditTodo(
                      todo: todo.copyWith(title: title, description: desc),
                    ),
                  );
                } else {
                  ctx.read<TodoBloc>().add(
                    OnAddTodo(
                      todo: Todo(
                        id: DateTime.now().millisecondsSinceEpoch,
                        title: title,
                        description: desc,
                        isCompleted: false,
                      ),
                    ),
                  );
                }
                Navigator.pop(context);
              },
              child: Text(isEdit ? "Update" : "Save"),
            ),
          ],
        );
      },
    );
  }
}
