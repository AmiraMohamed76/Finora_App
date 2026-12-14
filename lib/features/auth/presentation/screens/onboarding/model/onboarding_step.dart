import 'package:finora/core/theme/app_assets.dart';

enum OnboardingStep { welcome, track, budget, smarter }

extension OnboardingStepX on OnboardingStep {
  String get title => switch (this) {
    OnboardingStep.welcome => 'Welcome to\nFinora',
    OnboardingStep.track => 'Track Your\nExpenses & Income',
    OnboardingStep.budget => 'Set Budgets\n& Reach Your Goals',
    OnboardingStep.smarter => 'A Smarter Way\nto Manage Your Money',
  };

  String get subtitle => switch (this) {
    OnboardingStep.welcome =>
    'Your personal finance companion\nfor a brighter tomorrow.',
    OnboardingStep.track =>
    'See where your money goes\nand make smarter decisions.',
    OnboardingStep.budget =>
    'Create budgets, track your progress,\nand build the life you want.',
    OnboardingStep.smarter =>
    'Less stress. More control.\nA brighter financial future.',
  };

  String get primaryLabel => switch (this) {
    OnboardingStep.welcome || OnboardingStep.smarter => 'Get Started',
    _ => 'Next',
  };

  String get illustration => switch (this) {
    OnboardingStep.welcome => AppAssets.welcome,
    OnboardingStep.track => AppAssets.track,
    OnboardingStep.budget => AppAssets.budget,
    OnboardingStep.smarter => AppAssets.smarter,
  };

  bool get isLeftAligned => this == OnboardingStep.welcome;
}