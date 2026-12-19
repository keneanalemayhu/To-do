import 'package:material_ui/material_ui.dart';

import '../models/todo.dart';
import '../providers/todo_provider.dart';

/// Shows "Deleted ..." with an Undo action that restores [todo] at [index].
void showUndoDeleteSnackBar(
  ScaffoldMessengerState messenger,
  TodoProvider provider,
  Todo todo,
  int index,
) {
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text('Deleted "${todo.title}"'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () => provider.insertAt(index, todo),
        ),
      ),
    );
}
