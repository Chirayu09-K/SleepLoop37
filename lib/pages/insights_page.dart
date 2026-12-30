import 'package:material_ui/material_ui.dart';

import '../theme/theme_data.dart';

class InsightsPage extends StatelessWidget {
  const InsightsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: const Center(
        child: Text(
          'Coming Soon!',
          style: AppTheme.sectionTitleStyle,
        ),
      ),
    );
  }
}
