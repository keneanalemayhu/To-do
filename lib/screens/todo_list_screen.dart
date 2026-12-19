import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/todo_provider.dart';
import '../widgets/todo_tile.dart';
import '../widgets/undo_snackbar.dart';

class TodoListScreen extends StatelessWidget {
  const TodoListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final todos = context.watch<TodoProvider>().todos;

    return Scaffold(
      appBar: AppBar(title: const Text('Todos')),
      body: todos.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('No todos yet'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => context.push('/todo/new'),
                    child: const Text('Add your first todo'),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: todos.length,
              itemBuilder: (context, index) {
                final todo = todos[index];

                return TodoTile(
                  key: ValueKey(todo.id),
                  todo: todo,
                  onToggle: () => context.read<TodoProvider>().toggle(todo.id),
                  onTap: () => context.push('/todo/${todo.id}'),
                  onDelete: () {
                    final messenger = ScaffoldMessenger.of(context);
                    final provider = context.read<TodoProvider>();
                    final removedIndex = provider.remove(todo.id);

                    showUndoDeleteSnackBar(
                      messenger,
                      provider,
                      todo,
                      removedIndex,
                    );
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/todo/new'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
