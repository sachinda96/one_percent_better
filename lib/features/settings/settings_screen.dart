import 'package:material_ui/material_ui.dart';

import '../../shared/widgets/placeholder_screen.dart';

/// Placeholder — real screen built in a later step (see CLAUDE.md).
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(title: 'Settings', icon: Icons.settings_outlined);
  }
}
