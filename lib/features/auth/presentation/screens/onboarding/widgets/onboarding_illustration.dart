import 'package:finora/core/theme/app_colors.dart';
import 'package:finora/features/auth/presentation/screens/onboarding/model/onboarding_step.dart';
import 'package:flutter/material.dart';

class Illustration extends StatelessWidget {
  const Illustration({super.key, required this.step});

  final OnboardingStep step;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      step.illustration,
      fit: BoxFit.contain,
      width: double.infinity,
      errorBuilder: (_, __, ___) => const Icon(
        Icons.image_not_supported_outlined,
        size: 64,
        color: AppColors.sage,
      ),
    );
  }
}