import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:todo_test/core/router/route_names.dart';
import 'package:todo_test/features/billing/presentation/pages/billing_page.dart';
import 'package:todo_test/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:todo_test/features/todo/presentation/pages/todo_page.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: RouteNames.onboarding,
    routes: [
      GoRoute(
        path: RouteNames.onboarding,
        name: RouteNames.onboarding,
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: RouteNames.billing,
        name: RouteNames.billing,
        builder: (context, state) => const BillingPage(),
      ),
      GoRoute(
        path: RouteNames.todo,
        name: RouteNames.todo,
        builder: (context, state) => const TodoPage(),
      ),
    ],
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Page not found: ${state.uri}'))),
  );
}
