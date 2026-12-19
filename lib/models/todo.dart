class Todo {
  final String id;
  final String title;
  final String? note;
  final DateTime? dueDate;
  final bool isDone;

  const Todo({
    required this.id,
    required this.title,
    this.note,
    this.dueDate,
    this.isDone = false,
  });

  /// Returns a copy with the given fields replaced. Use [clearNote] /
  /// [clearDueDate] to set those optional fields back to null.
  Todo copyWith({
    String? title,
    String? note,
    DateTime? dueDate,
    bool? isDone,
    bool clearNote = false,
    bool clearDueDate = false,
  }) {
    return Todo(
      id: id,
      title: title ?? this.title,
      note: clearNote ? null : (note ?? this.note),
      dueDate: clearDueDate ? null : (dueDate ?? this.dueDate),
      isDone: isDone ?? this.isDone,
    );
  }
}
