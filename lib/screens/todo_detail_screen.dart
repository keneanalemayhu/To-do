import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/todo.dart';
import '../providers/todo_provider.dart';
import '../widgets/undo_snackbar.dart';

/// Detail screen. [todoId] is null for `/todo/new`.
class TodoDetailScreen extends StatefulWidget {
  final String? todoId;

  const TodoDetailScreen({super.key, this.todoId});

  @override
  State<TodoDetailScreen> createState() => _TodoDetailScreenState();
}

class _TodoDetailScreenState extends State<TodoDetailScreen> {
  final _titleController = TextEditingController();
  final _noteController = TextEditingController();
  DateTime? _dueDate;
  Todo? _existing;
  bool _notFound = false;

  @override
  void initState() {
    super.initState();
    final id = widget.todoId;
    if (id != null) {
      final todo = context.read<TodoProvider>().getById(id);
      if (todo == null) {
        _notFound = true;
      } else {
        _existing = todo;
        _titleController.text = todo.title;
        _noteController.text = todo.note ?? '';
        _dueDate = todo.dueDate;
      }
    }
    // Rebuild when the title changes so Save can enable/disable.
    _titleController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  bool get _canSave => _titleController.text.trim().isNotEmpty;

  void _leave() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/');
    }
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 10),
    );
    if (picked != null) {
      setState(() => _dueDate = picked);
    }
  }

  void _save() {
    final provider = context.read<TodoProvider>();
    final note = _noteController.text.trim();
    final existing = _existing;
    final todo = Todo(
      id: existing?.id ?? provider.newId(),
      title: _titleController.text.trim(),
      note: note.isEmpty ? null : note,
      dueDate: _dueDate,
      isDone: existing?.isDone ?? false,
    );
    if (existing == null) {
      provider.add(todo);
    } else {
      provider.update(todo);
    }
    _leave();
  }

  void _delete() {
    final todo = _existing!;
    final provider = context.read<TodoProvider>();
    final messenger = ScaffoldMessenger.of(context);
    final index = provider.remove(todo.id);
    _leave();
    showUndoDeleteSnackBar(messenger, provider, todo, index);
  }

  @override
  Widget build(BuildContext context) {
    if (_notFound) {
      return Scaffold(
        appBar: AppBar(title: const Text('Todo')),
        body: const Center(child: Text('Todo not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(_existing == null ? 'New Todo' : 'Edit Todo')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: _noteController,
              decoration: const InputDecoration(labelText: 'Note'),
            ),
            const SizedBox(height: 12),

            TextButton(
              onPressed: _pickDate,
              child: Text(
                _dueDate == null
                    ? 'Add due date'
                    : DateFormat.yMMMd().format(_dueDate!),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _canSave ? _save : null,
                child: const Text('Save'),
              ),
            ),

            if (_existing != null)
              TextButton(onPressed: _delete, child: const Text('Delete')),
          ],
        ),
      ),
    );
  }
}
