import 'package:material_ui/material_ui.dart';

import 'pages/splash_page.dart';
import 'theme/theme_data.dart';

class SleepLoopApp extends StatelessWidget {
  const SleepLoopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SleepLoop',
      theme: AppTheme.lightTheme,
      home: const SplashPage(),
    );
  }
}
