import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_test/features/todo/domain/entities/todo.dart';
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
    emit(state.copyWith(status: TodoStatus.loading));
    try {
      final todos = await _repository.getTodos();
      emit(state.copyWith(status: TodoStatus.loaded, todos: todos));
    } catch (e) {
      emit(
        state.copyWith(status: TodoStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onAdd(TodoAdd event, Emitter<TodoState> emit) async {
    try {
      final todo = Todo(
        id: '',
        title: event.title,
        description: event.description,
        createdAt: DateTime.now(),
      );
      await _repository.addTodo(todo);
      add(const TodoLoadAll());
    } catch (e) {
      emit(
        state.copyWith(status: TodoStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onToggleStatus(
    TodoToggleStatus event,
    Emitter<TodoState> emit,
  ) async {
    try {
      await _repository.toggleTodoStatus(event.id);
      add(const TodoLoadAll());
    } catch (e) {
      emit(
        state.copyWith(status: TodoStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onDelete(TodoDelete event, Emitter<TodoState> emit) async {
    try {
      await _repository.deleteTodo(event.id);
      add(const TodoLoadAll());
    } catch (e) {
      emit(
        state.copyWith(status: TodoStatus.error, errorMessage: e.toString()),
      );
    }
  }
}
