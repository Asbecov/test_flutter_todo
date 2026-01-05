import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_test/features/todo/data/repositories/todo_repository_impl.dart';
import 'package:todo_test/features/todo/presentation/bloc/todo_bloc.dart';
import 'package:todo_test/features/todo/presentation/bloc/todo_event.dart';
import 'package:todo_test/features/todo/presentation/bloc/todo_state.dart';
import 'package:todo_test/features/todo/presentation/widgets/add_todo_dialog.dart';
import 'package:todo_test/features/todo/presentation/widgets/todo_list_item.dart';

class TodoPage extends StatelessWidget {
  const TodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          TodoBloc(repository: TodoRepositoryImpl())..add(const TodoLoadAll()),
      child: const TodoView(),
    );
  }
}

class TodoView extends StatelessWidget {
  const TodoView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Todos')),
      body: BlocBuilder<TodoBloc, TodoState>(
        builder: (context, state) {
          if (state.status == TodoStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == TodoStatus.error) {
            return Center(child: Text('Error: ${state.errorMessage}'));
          }

          if (state.todos.isEmpty) {
            return const Center(
              child: Text(
                'No todos yet.\nTap + to add one!',
                textAlign: TextAlign.center,
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: state.todos.length,
            itemBuilder: (context, index) {
              final todo = state.todos[index];
              return TodoListItem(
                todo: todo,
                onToggle: () {
                  context.read<TodoBloc>().add(TodoToggleStatus(todo.id));
                },
                onDelete: () {
                  context.read<TodoBloc>().add(TodoDelete(todo.id));
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddTodoDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddTodoDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AddTodoDialog(
        onAdd: (title, description) {
          context.read<TodoBloc>().add(
            TodoAdd(title: title, description: description),
          );
        },
      ),
    );
  }
}
