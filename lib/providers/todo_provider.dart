import 'package:flutter/foundation.dart';

import '../models/todo.dart';

class TodoProvider extends ChangeNotifier {
  final List<Todo> _todos = [];

  List<Todo> get todos => List.unmodifiable(_todos);

  Todo? getById(String id) {
    for (final todo in _todos) {
      if (todo.id == id) return todo;
    }
    return null;
  }

  String newId() => DateTime.now().microsecondsSinceEpoch.toString();

  void add(Todo todo) {
    _todos.insert(0, todo);
    notifyListeners();
  }

  void update(Todo todo) {
    final index = _todos.indexWhere((t) => t.id == todo.id);
    if (index == -1) return;
    _todos[index] = todo;
    notifyListeners();
  }

  void toggle(String id) {
    final index = _todos.indexWhere((t) => t.id == id);
    if (index == -1) return;
    _todos[index] = _todos[index].copyWith(isDone: !_todos[index].isDone);
    notifyListeners();
  }

  /// Removes a todo and returns the index it had (or -1), so it can be
  /// restored in the same place with [insertAt] (Undo).
  int remove(String id) {
    final index = _todos.indexWhere((t) => t.id == id);
    if (index == -1) return -1;
    _todos.removeAt(index);
    notifyListeners();
    return index;
  }

  void insertAt(int index, Todo todo) {
    final safeIndex = index.clamp(0, _todos.length);
    _todos.insert(safeIndex, todo);
    notifyListeners();
  }
}
