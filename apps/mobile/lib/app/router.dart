import 'package:go_router/go_router.dart';

import '../features/home/home_screen.dart';
import '../features/login/login_screen.dart';

GoRouter buildRouter() {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
    ],
  );
}

/// Named for tests that assert routes without pumping the app.
const homeRoute = '/';
const loginRoute = '/login';
