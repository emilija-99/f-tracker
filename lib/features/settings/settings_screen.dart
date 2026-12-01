import 'package:material_ui/material_ui.dart';

import '../../app/placeholder_view.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderView(
      icon: Icons.settings,
      text: 'Currency, month start day, account, and export settings will appear here.',
    );
  }
}
