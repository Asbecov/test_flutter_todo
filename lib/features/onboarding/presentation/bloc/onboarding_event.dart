sealed class OnboardingEvent {
  const OnboardingEvent();
}

class OnboardingNextPage extends OnboardingEvent {
  const OnboardingNextPage();
}

class OnboardingCompleted extends OnboardingEvent {
  const OnboardingCompleted();
}
