import 'package:material_ui/material_ui.dart';

import '../../shared/widgets/placeholder_screen.dart';

/// Placeholder — real screen built in a later step (see CLAUDE.md).
class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(title: 'Progress', icon: Icons.trending_up);
  }
}
