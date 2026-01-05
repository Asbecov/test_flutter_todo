// ignore: depend_on_referenced_packages
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:todo_test/features/todo/domain/entities/todo.dart';

part 'todo_state.freezed.dart';

enum TodoStatus { initial, loading, loaded, error }

@freezed
class TodoState with _$TodoState {
  @override
  final String? errorMessage;
  @override
  final TodoStatus status;
  @override
  final List<Todo> todos;

  const TodoState({
    this.status = TodoStatus.initial,
    this.todos = const [],
    this.errorMessage,
  });

  List<Todo> get completedTodos => todos.where((t) => t.isCompleted).toList();
  List<Todo> get pendingTodos => todos.where((t) => !t.isCompleted).toList();

  int get completedTasksCount => completedTodos.length;
  int get inProgressTasksCount => pendingTodos.length;
  int get totalTasksCount => todos.length;
}
