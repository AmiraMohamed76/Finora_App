import 'package:finora/core/theme/app_assets.dart';
import 'package:finora/core/theme/app_colors.dart';
import 'package:finora/features/auth/presentation/screens/onboarding/widgets/login_row.dart';
import 'package:finora/features/auth/presentation/screens/onboarding/widgets/onboarding_page.dart';
import 'package:finora/features/auth/presentation/screens/onboarding/widgets/page_dots.dart';
import 'package:flutter/material.dart';

import 'model/onboarding_step.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    required this.onFinished,
    required this.onLogin,
  });

  final VoidCallback onFinished;
  final VoidCallback onLogin;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const _steps = OnboardingStep.values;

  final _controller = PageController();
  int _index = 0;

  bool get _isLast => _index == _steps.length - 1;
  OnboardingStep get _current => _steps[_index];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onNext() {
    if (_isLast) {
      widget.onFinished();
      return;
    }
    _controller.nextPage(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 16),
              const _FinoraLogo(),
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: _steps.length,
                  onPageChanged: (i) => setState(() => _index = i),
                  itemBuilder: (_, i) => OnboardingPage(step: _steps[i]),
                ),
              ),
              PageDots(count: _steps.length, current: _index),
              const SizedBox(height: 24),
              _PrimaryButton(label: _current.primaryLabel, onPressed: _onNext),
              const SizedBox(height: 12),
              SizedBox(height: 48, child: _buildSecondaryAction()),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSecondaryAction() => switch (_current) {
    OnboardingStep.welcome => LoginRow(onLogin: widget.onLogin),
    OnboardingStep.track || OnboardingStep.budget => TextButton(
      onPressed: widget.onLogin,
      child: const Text(
        'Skip',
        style: TextStyle(color: AppColors.forest, fontSize: 14),
      ),
    ),
    OnboardingStep.smarter => const SizedBox.shrink(),
  };
}

class _FinoraLogo extends StatelessWidget {
  const _FinoraLogo();

  @override
  Widget build(BuildContext context) {
    return Image.asset(AppAssets.logo, height: 32, fit: BoxFit.contain);
  }
}

class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.forest,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: const StadiumBorder(),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        child: Text(label),
      ),
    );
  }
}

