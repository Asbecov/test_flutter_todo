import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Billing
import 'package:todo_test/features/billing/data/local_data_source/local_data_source.dart';
import 'package:todo_test/features/billing/data/local_data_source/local_data_source_impl.dart';
import 'package:todo_test/features/billing/data/repositories/billing_repository_impl.dart';
import 'package:todo_test/features/billing/domain/repositories/billing_repository.dart';
import 'package:todo_test/features/billing/presentation/bloc/billing_bloc.dart';

// Onboarding
import 'package:todo_test/features/onboarding/data/local_data_source/local_data_source.dart';
import 'package:todo_test/features/onboarding/data/local_data_source/local_data_source_impl.dart';
import 'package:todo_test/features/onboarding/data/repositories/onboarding_repository_impl.dart';
import 'package:todo_test/features/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:todo_test/features/onboarding/presentation/bloc/onboarding_bloc.dart';

// Todo
import 'package:todo_test/features/todo/data/local_data_source/local_data_source.dart';
import 'package:todo_test/features/todo/data/local_data_source/local_data_source_impl.dart';
import 'package:todo_test/features/todo/data/repositories/todo_repository_impl.dart';
import 'package:todo_test/features/todo/domain/repositories/todo_repository.dart';
import 'package:todo_test/features/todo/presentation/bloc/todo_bloc.dart';

final GetIt di = GetIt.instance;

Future<void> configureDependencies() async {
  final sharedPreferences = await SharedPreferences.getInstance();
  di.registerSingleton<SharedPreferences>(sharedPreferences);

  _registerDataSources();

  _registerRepositories();

  _registerConstants();

  _registerBlocs();
}

Future _registerConstants() async {
  final bool onboardingCompleted = await di<OnboardingLocalDataSource>()
      .getOnboardingCompleted();
  final bool isSubscribed =
      (await di<BillingLocalDataSource>().getCurrentSubscription()) != null;

  di.registerSingleton<Map<String, bool>>({
    "onboardingCompleted": onboardingCompleted,
    "isSubscribed": isSubscribed,
  });
}

void _registerDataSources() {
  di.registerLazySingleton<OnboardingLocalDataSource>(
    () => OnboardingLocalDataSourceImpl(
      sharedPreferences: di<SharedPreferences>(),
    ),
  );

  di.registerLazySingleton<BillingLocalDataSource>(
    () =>
        BillingLocalDataSourceImpl(sharedPreferences: di<SharedPreferences>()),
  );

  di.registerLazySingleton<TodoLocalDataSource>(() => LocalDataSourceImpl());
}

void _registerRepositories() {
  di.registerLazySingleton<OnboardingRepository>(
    () => OnboardingRepositoryImpl(
      localDataSource: di<OnboardingLocalDataSource>(),
    ),
  );

  di.registerLazySingleton<BillingRepository>(
    () => BillingRepositoryImpl(localDataSource: di<BillingLocalDataSource>()),
  );

  di.registerLazySingleton<TodoRepository>(
    () => TodoRepositoryImpl(localDataSource: di<TodoLocalDataSource>()),
  );
}

void _registerBlocs() {
  di.registerFactory<OnboardingBloc>(
    () => OnboardingBloc(repository: di<OnboardingRepository>()),
  );

  di.registerFactory<BillingBloc>(
    () => BillingBloc(repository: di<BillingRepository>()),
  );

  di.registerFactory<TodoBloc>(
    () => TodoBloc(repository: di<TodoRepository>()),
  );
}
