import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_test/features/todo/domain/repositories/todo_repository.dart';
import 'package:todo_test/features/todo/presentation/bloc/todo_event.dart';
import 'package:todo_test/features/todo/presentation/bloc/todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TodoRepository _repository;

  TodoBloc({required TodoRepository repository})
    : _repository = repository,
      super(const TodoState()) {
    on<TodoLoadAll>(_onLoadAll);
    on<TodoAdd>(_onAdd);
    on<TodoToggleStatus>(_onToggleStatus);
    on<TodoDelete>(_onDelete);
  }

  Future<void> _onLoadAll(TodoLoadAll event, Emitter<TodoState> emit) async {
    emit(state.copyWith(status: TodoStatus.loading, errorMessage: null));

    final result = await _repository.getTodos();
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: TodoStatus.error,
          errorMessage: 'Failed to load todos',
        ),
      ),
      (todos) => emit(state.copyWith(status: TodoStatus.loaded, todos: todos)),
    );
  }

  Future<void> _onAdd(TodoAdd event, Emitter<TodoState> emit) async {
    final result = await _repository.addTodo(event.title, event.description);
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: 'Failed to add todo')),
      (todo) => emit(
        state.copyWith(todos: [...state.todos, todo], errorMessage: null),
      ),
    );
  }

  Future<void> _onToggleStatus(
    TodoToggleStatus event,
    Emitter<TodoState> emit,
  ) async {
    final result = await _repository.toggleTodoStatus(event.id);
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: 'Failed to update todo')),
      (updatedTodo) {
        final updatedTodos = state.todos.map((todo) {
          return todo.id == event.id ? updatedTodo : todo;
        }).toList();
        emit(state.copyWith(todos: updatedTodos, errorMessage: null));
      },
    );
  }

  Future<void> _onDelete(TodoDelete event, Emitter<TodoState> emit) async {
    final result = await _repository.deleteTodo(event.id);
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: 'Failed to delete todo')),
      (_) {
        final updatedTodos = state.todos
            .where((t) => t.id != event.id)
            .toList();
        emit(state.copyWith(todos: updatedTodos, errorMessage: null));
      },
    );
  }
}
