import 'package:todo_test/features/todo/data/models/todo_model.dart';
import 'package:todo_test/features/todo/domain/entities/todo.dart';
import 'package:todo_test/features/todo/domain/repositories/todo_repository.dart';

class TodoRepositoryImpl implements TodoRepository {
  final List<TodoModel> _todos = [];

  @override
  Future<List<Todo>> getTodos() async {
    return List.unmodifiable(_todos);
  }

  @override
  Future<Todo> addTodo(Todo todo) async {
    final model = TodoModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: todo.title,
      description: todo.description,
      isCompleted: todo.isCompleted,
      createdAt: DateTime.now(),
    );
    _todos.add(model);
    return model;
  }

  @override
  Future<Todo> updateTodo(Todo todo) async {
    final index = _todos.indexWhere((t) => t.id == todo.id);
    if (index != -1) {
      final updated = TodoModel(
        id: todo.id,
        title: todo.title,
        description: todo.description,
        isCompleted: todo.isCompleted,
        createdAt: todo.createdAt,
      );
      _todos[index] = updated;
      return updated;
    }
    throw Exception('Todo not found');
  }

  @override
  Future<void> deleteTodo(String id) async {
    _todos.removeWhere((t) => t.id == id);
  }

  @override
  Future<Todo> toggleTodoStatus(String id) async {
    final index = _todos.indexWhere((t) => t.id == id);
    if (index != -1) {
      final todo = _todos[index];
      final updated = todo.copyWith(isCompleted: !todo.isCompleted);
      _todos[index] = updated;
      return updated;
    }
    throw Exception('Todo not found');
  }
}
