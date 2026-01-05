import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:todo_test/core/di/di.dart';
import 'package:todo_test/core/router/route_names.dart';
import 'package:todo_test/features/billing/presentation/bloc/billing_bloc.dart';
import 'package:todo_test/features/billing/presentation/pages/billing_page.dart';
import 'package:todo_test/features/onboarding/presentation/bloc/onboarding_bloc.dart';
import 'package:todo_test/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:todo_test/features/todo/presentation/bloc/todo_bloc.dart';
import 'package:todo_test/features/todo/presentation/pages/todo_page.dart';

class AppRouter {
  AppRouter._();

  static AppRouter instance = AppRouter._();

  late final GoRouter router = GoRouter(
    initialLocation: onboarding,
    redirect: (context, state) {
      final onboardingCompleted =
          di<Map<String, bool>>()["onboardingCompleted"] ?? false;
      final isSubscribed = di<Map<String, bool>>()["isSubscribed"] ?? false;

      print(
        'Redirect check: onboardingCompleted=$onboardingCompleted, isSubscribed=$isSubscribed, currentLocation=${state.matchedLocation}',
      );

      if (isSubscribed &&
          onboardingCompleted &&
          state.matchedLocation == onboarding) {
        return todo;
      }

      if (onboardingCompleted &&
          !isSubscribed &&
          state.matchedLocation == onboarding) {
        return billing;
      }

      return null;
    },
    routes: [
      if (di<Map<String, bool>>()["onboardingCompleted"] == false)
        GoRoute(
          path: onboarding,
          name: onboarding,
          builder: (context, state) => BlocProvider(
            create: (_) => di<OnboardingBloc>(),
            child: const OnboardingPage(),
          ),
        ),

      GoRoute(
        path: billing,
        name: billing,
        builder: (context, state) => BlocProvider(
          create: (_) => di<BillingBloc>(),
          child: const BillingPage(),
        ),
      ),
      GoRoute(
        path: todo,
        name: todo,
        builder: (context, state) => BlocProvider(
          create: (_) => di<TodoBloc>(),
          child: const TodoPage(),
        ),
      ),
    ],
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Page not found: ${state.uri}'))),
  );
}
