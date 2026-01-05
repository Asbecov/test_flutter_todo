import 'package:todo_test/features/todo/domain/entities/todo.dart';

enum TodoStatus { initial, loading, loaded, error }

class TodoState {
  final TodoStatus status;
  final List<Todo> todos;
  final String? errorMessage;

  const TodoState({
    this.status = TodoStatus.initial,
    this.todos = const [],
    this.errorMessage,
  });

  TodoState copyWith({
    TodoStatus? status,
    List<Todo>? todos,
    String? errorMessage,
  }) {
    return TodoState(
      status: status ?? this.status,
      todos: todos ?? this.todos,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  List<Todo> get completedTodos => todos.where((t) => t.isCompleted).toList();
  List<Todo> get pendingTodos => todos.where((t) => !t.isCompleted).toList();
}
