import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'onboarding_1_page.dart';
import '../theme/theme_data.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _navigateToOnboarding();
  }

  void _navigateToOnboarding() {
    _timer = Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const Onboarding1Page()),
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/SleepLoop_logo.png',
                height: 120,
                width: 120,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.nights_stay_rounded,
                    size: 100,
                    color: AppTheme.primaryColor,
                  );
                },
              ),
              const SizedBox(height: 24),
              const Text(
                'SleepLoop',
                style: AppTheme.appTitleStyle,
              ),
              const SizedBox(height: 8),
              const Text(
                'Track your sleep. Build better habits.',
                style: AppTheme.bodyStyle,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
