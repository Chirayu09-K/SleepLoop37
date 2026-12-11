import 'package:material_ui/material_ui.dart';

import '../widgets/custom_button.dart';
import '../widgets/feature_item.dart';
import 'onboarding_3_page.dart';

class Onboarding2Page extends StatelessWidget {
  const Onboarding2Page({super.key});

  void _navigateToNext(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const Onboarding3Page()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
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

              // Heading
              const Text(
                'Consistent Schedule',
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
                'Establish a reliable sleep schedule and stay on track every single night.',
                style: TextStyle(
                  fontSize: 15,
                  color: Color(0xFF6B7280),
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),

              // Feature 2
              const FeatureItem(
                icon: Icons.schedule_rounded,
                title: 'Build a consistent sleep schedule',
                description:
                    'Set reminders and maintain healthy sleep timings.',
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
