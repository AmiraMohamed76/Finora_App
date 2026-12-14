import 'package:finora/core/theme/app_colors.dart';
import 'package:finora/features/auth/presentation/screens/onboarding/model/onboarding_step.dart';
import 'package:flutter/material.dart';

import 'onboarding_illustration.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key, required this.step});

  final OnboardingStep step;

  @override
  Widget build(BuildContext context) {
    final text = _buildTextBlock();
    final art = Expanded(
      child: Center(child: Illustration(step: step)),
    );

    return Column(
      children: step.isLeftAligned
          ? [const SizedBox(height: 42), text, art]
          : [art, text, const SizedBox(height: 16)],
    );
  }

  Widget _buildTextBlock() {
    final left = step.isLeftAligned;
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: left
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: [
          Text(
            step.title,
            textAlign: left ? TextAlign.start : TextAlign.center,
            style: TextStyle(
              fontSize: left ? 36 : 26,
              height: 1.15,
              fontWeight: FontWeight.w600,
              color: AppColors.forest,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            step.subtitle,
            textAlign: left ? TextAlign.start : TextAlign.center,
            style: const TextStyle(
              fontSize: 15,
              height: 1.5,
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
