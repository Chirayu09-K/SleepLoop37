import 'package:material_ui/material_ui.dart';

import '../theme/theme_data.dart';

/// A reusable feature item widget displaying an icon, title, and description.
class FeatureItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const FeatureItem({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppTheme.iconBackgroundColor,
            borderRadius: AppTheme.standardBorderRadius,
          ),
          child: Icon(icon, color: AppTheme.primaryColor, size: 24),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTheme.featureTitleStyle,
              ),
              const SizedBox(height: 2),
              Text(
                description,
                style: AppTheme.featureDescriptionStyle,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
