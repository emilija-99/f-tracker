import 'package:material_ui/material_ui.dart';

import '../../app/placeholder_view.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderView(
      icon: Icons.bar_chart,
      text: 'Spending statistics by category, day, and month will appear here.',
    );
  }
}
