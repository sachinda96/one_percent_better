import 'package:material_ui/material_ui.dart';

import '../../theme/app_theme.dart';

/// Temporary stand-in until the real screen is built.
class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({super.key, required this.title, required this.icon});

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.tabPageMargin),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: theme.textTheme.headlineLarge),
            const Spacer(),
            Center(
              child: Column(
                children: [
                  Icon(icon, size: 48, color: cs.outline),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    '$title screen coming soon',
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(color: cs.onSurfaceVariant),
                  ),
                ],
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
