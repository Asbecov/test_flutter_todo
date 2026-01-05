import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:todo_test/core/router/route_names.dart';
import 'package:todo_test/features/onboarding/data/repositories/onboarding_repository_impl.dart';
import 'package:todo_test/features/onboarding/presentation/bloc/onboarding_bloc.dart';
import 'package:todo_test/features/onboarding/presentation/bloc/onboarding_event.dart';
import 'package:todo_test/features/onboarding/presentation/bloc/onboarding_state.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          OnboardingBloc(repository: OnboardingRepositoryImpl()),
      child: const OnboardingView(),
    );
  }
}

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<OnboardingBloc, OnboardingState>(
      listenWhen: (previous, current) =>
          previous.isCompleted != current.isCompleted,
      listener: (context, state) {
        if (state.isCompleted) {
          context.go(RouteNames.billing);
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Welcome')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Onboarding Screen', style: TextStyle(fontSize: 24)),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  context.read<OnboardingBloc>().add(
                    const OnboardingCompleted(),
                  );
                },
                child: const Text('Get Started'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
