import 'package:material_ui/material_ui.dart';

import '../widgets/custom_button.dart';
import '../widgets/feature_item.dart';
import 'onboarding_2_page.dart';

class Onboarding1Page extends StatelessWidget {
  const Onboarding1Page({super.key});

  void _navigateToNext(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const Onboarding2Page()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),
              // Logo
              Image.asset(
                'lib/assets/images/SleepLoop_logo.png',
                height: 100,
                width: 100,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.nights_stay_rounded,
                    size: 80,
                    color: Color(0xFF0F172A),
                  );
                },
              ),
              const SizedBox(height: 24),

              // Welcome Heading
              const Text(
                'Welcome to SleepLoop',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1F2937),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),

              // Description
              const Text(
                'SleepLoop helps you build better sleep habits and improve your sleep routine for a healthier lifestyle.',
                style: TextStyle(
                  fontSize: 15,
                  color: Color(0xFF6B7280),
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),

              // Feature 1
              const FeatureItem(
                icon: Icons.track_changes_rounded,
                title: 'Track your sleep habits',
                description:
                    'Monitor your nightly rest and understand patterns.',
              ),

              const Spacer(flex: 2),

              // Next Button
              CustomButton(
                text: 'Next',
                onPressed: () => _navigateToNext(context),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
