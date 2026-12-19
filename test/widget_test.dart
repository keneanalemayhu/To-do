import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/models/todo.dart';
import 'package:todo_app/providers/todo_provider.dart';

void main() {
  test('add, toggle, remove and undo', () {
    final p = TodoProvider();
    p.add(const Todo(id: '1', title: 'a'));
    p.add(const Todo(id: '2', title: 'b'));
    expect(p.todos.first.id, '2');

    p.toggle('1');
    expect(p.getById('1')!.isDone, true);

    final removed = p.getById('2')!;
    final index = p.remove('2');
    expect(p.getById('2'), isNull);

    p.insertAt(index, removed);
    expect(p.todos.first.id, '2');
  });
}
