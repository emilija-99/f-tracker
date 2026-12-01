import 'package:material_ui/material_ui.dart';

import '../../app/placeholder_view.dart';

class SavingsScreen extends StatelessWidget {
  const SavingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderView(
      icon: Icons.savings,
      text: 'Savings goals and predictions will appear here.',
    );
  }
}
