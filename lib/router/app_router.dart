import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../screens/todo_detail_screen.dart';
import '../screens/todo_list_screen.dart';

// Simple fade transition between screens.
CustomTransitionPage<void> _fade(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) =>
        FadeTransition(opacity: animation, child: child),
  );
}

final GoRouter appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      pageBuilder: (context, state) => _fade(state, const TodoListScreen()),
    ),
    // Must come before '/todo/:id' so "new" isn't treated as an id.
    GoRoute(
      path: '/todo/new',
      pageBuilder: (context, state) => _fade(state, const TodoDetailScreen()),
    ),
    GoRoute(
      path: '/todo/:id',
      pageBuilder: (context, state) =>
          _fade(state, TodoDetailScreen(todoId: state.pathParameters['id'])),
    ),
  ],
);
