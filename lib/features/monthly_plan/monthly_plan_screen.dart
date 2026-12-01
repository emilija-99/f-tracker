import 'package:material_ui/material_ui.dart';

import '../../app/placeholder_view.dart';

class MonthlyPlanScreen extends StatelessWidget {
  const MonthlyPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderView(
      icon: Icons.table_chart,
      text: 'Your monthly table of planned fixed expenses will appear here.',
    );
  }
}
