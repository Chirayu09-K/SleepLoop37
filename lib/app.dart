import 'package:material_ui/material_ui.dart';
import 'pages/splash_page.dart';

class SleepLoopApp extends StatelessWidget {
  const SleepLoopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SleepLoop',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0F172A),
          primary: const Color(0xFF0F172A),
        ),
        useMaterial3: true,
      ),
      home: const SplashPage(),
    );
  }
}
