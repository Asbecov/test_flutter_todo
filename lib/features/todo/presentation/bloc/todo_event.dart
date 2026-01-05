abstract class TodoEvent {
  const TodoEvent();
}

class TodoLoadAll extends TodoEvent {
  const TodoLoadAll();
}

class TodoAdd extends TodoEvent {
  final String title;
  final String? description;

  const TodoAdd({required this.title, this.description});
}

class TodoToggleStatus extends TodoEvent {
  final String id;

  const TodoToggleStatus(this.id);
}

class TodoDelete extends TodoEvent {
  final String id;

  const TodoDelete(this.id);
}
