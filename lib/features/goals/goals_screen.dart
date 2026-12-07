import 'package:material_ui/material_ui.dart';

import '../../shared/widgets/placeholder_screen.dart';

/// Placeholder — real screen built in a later step (see CLAUDE.md).
class GoalsScreen extends StatelessWidget {
  const GoalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(title: 'My Goals', icon: Icons.flag_outlined);
  }
}
