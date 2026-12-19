import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../models/todo.dart';

class TodoTile extends StatelessWidget {
  final Todo todo;
  final VoidCallback onToggle;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const TodoTile({
    super.key,
    required this.todo,
    required this.onToggle,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final due = todo.dueDate;
    return ListTile(
      onTap: onTap,
      leading: Checkbox(value: todo.isDone, onChanged: (_) => onToggle()),
      // Animates the strikethrough when a todo is marked done.
      title: AnimatedDefaultTextStyle(
        duration: const Duration(milliseconds: 200),
        style: TextStyle(
          fontSize: 16,
          color: Theme.of(context).colorScheme.onSurface,
          decoration: todo.isDone
              ? TextDecoration.lineThrough
              : TextDecoration.none,
        ),
        child: Text(todo.title),
      ),
      subtitle: due == null ? null : Text(DateFormat.yMMMd().format(due)),
      trailing: IconButton(icon: const Icon(Icons.delete), onPressed: onDelete),
    );
  }
}
