import 'package:material_ui/material_ui.dart';

import '../widgets/custom_button.dart';
import '../widgets/feature_item.dart';
import '../theme/theme_data.dart';
import 'login_page.dart';

class Onboarding3Page extends StatelessWidget {
  const Onboarding3Page({super.key});

  void _navigateToLogin(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF0F172A)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24.0, 0, 24.0, 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),
              // Logo
              Image.asset(
                'assets/images/SleepLoop_logo.png',
                height: 100,
                width: 100,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.nights_stay_rounded,
                    size: 80,
                    color: AppTheme.primaryColor,
                  );
                },
              ),
              const SizedBox(height: 24),

              // Heading
              const Text(
                'Improve Routine',
                style: AppTheme.onboardingTitleStyle,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),

              // Description
              const Text(
                'Transform your nights and wake up feeling refreshed and ready for the day.',
                style: AppTheme.onboardingBodyStyle,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),

              // Feature 3
              const FeatureItem(
                icon: Icons.trending_up_rounded,
                title: 'Improve your sleep routine',
                description:
                    'Get actionable insights to wake up feeling refreshed.',
              ),

              const Spacer(flex: 2),

              // Get Started Button
              CustomButton(
                text: 'Get Started',
                onPressed: () => _navigateToLogin(context),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
