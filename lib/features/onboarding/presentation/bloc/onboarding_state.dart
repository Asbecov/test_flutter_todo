// ignore: depend_on_referenced_packages
import 'package:freezed_annotation/freezed_annotation.dart';

part 'onboarding_state.freezed.dart';

class OnboardingPageInfo {
  final String emoji;
  final String title;
  final String description;

  const OnboardingPageInfo({
    required this.emoji,
    required this.title,
    required this.description,
  });
}

@freezed
class OnboardingState with _$OnboardingState {
  @override
  final int currentPage;
  @override
  final bool isCompleted;
  @override
  final bool isLoading;
  @override
  final String? errorMessage;

  const OnboardingState({
    this.currentPage = 0,
    this.isCompleted = false,
    this.isLoading = false,
    this.errorMessage,
  });

  static const List<OnboardingPageInfo> pages = [
    OnboardingPageInfo(
      emoji: '👋',
      title: 'Welcome',
      description: 'Manage your tasks and boost your productivity.',
    ),
    OnboardingPageInfo(
      emoji: '⚡',
      title: 'Stay Organized',
      description: 'Keep track of everything in one place.',
    ),
    OnboardingPageInfo(
      emoji: '🎯',
      title: 'Get Things Done',
      description: "Let's get started on your journey.",
    ),
  ];

  bool get isLastPage => currentPage == pages.length - 1;
  bool get isFirstPage => currentPage == 0;
  int get pageCount => pages.length;
}
