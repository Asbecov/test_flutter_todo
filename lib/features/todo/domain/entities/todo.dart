abstract class Todo {
  final int id;
  final String title;
  final String? description;
  final bool isCompleted;

  const Todo({
    required this.id,
    required this.title,
    this.description,
    this.isCompleted = false,
  });
}
