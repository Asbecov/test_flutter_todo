import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:todo_test/core/router/route_names.dart';
import 'package:todo_test/features/billing/data/repositories/billing_repository_impl.dart';
import 'package:todo_test/features/billing/presentation/bloc/billing_bloc.dart';
import 'package:todo_test/features/billing/presentation/bloc/billing_event.dart';
import 'package:todo_test/features/billing/presentation/bloc/billing_state.dart';

class BillingPage extends StatelessWidget {
  const BillingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          BillingBloc(repository: BillingRepositoryImpl())
            ..add(const BillingLoadSubscriptions()),
      child: const BillingView(),
    );
  }
}

class BillingView extends StatelessWidget {
  const BillingView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<BillingBloc, BillingState>(
      listenWhen: (previous, current) =>
          previous.isCompleted != current.isCompleted,
      listener: (context, state) {
        if (state.isCompleted) {
          context.go(RouteNames.todo);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Choose Your Plan'),
          actions: [
            TextButton(
              onPressed: () {
                context.read<BillingBloc>().add(const BillingSkipped());
              },
              child: const Text('Skip'),
            ),
          ],
        ),
        body: BlocBuilder<BillingBloc, BillingState>(
          builder: (context, state) {
            if (state.status == BillingStatus.loading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.status == BillingStatus.error) {
              return Center(child: Text('Error: ${state.errorMessage}'));
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.subscriptions.length,
              itemBuilder: (context, index) {
                final subscription = state.subscriptions[index];
                return Card(
                  child: ListTile(
                    title: Text(subscription.name),
                    subtitle: Text(
                      '\$${subscription.price.toStringAsFixed(2)}/month',
                    ),
                    trailing: ElevatedButton(
                      onPressed: () {
                        context.read<BillingBloc>().add(
                          BillingSelectPlan(subscription.id),
                        );
                      },
                      child: Text(
                        subscription.price == 0 ? 'Select' : 'Subscribe',
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
