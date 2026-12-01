import 'package:material_ui/material_ui.dart';

import '../../app/widgets.dart';

class DailyScreen extends StatelessWidget {
  const DailyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample layout with empty values until real data arrives in Phase 1.
    const tiles = [
      StatTile(
        label: 'Spent today',
        value: '0',
        unit: 'RSD',
        progress: 0,
        caption: 'No entries yet',
      ),
      StatTile(
        label: 'Spent this month',
        value: '0',
        unit: '/ 0 RSD planned',
        progress: 0,
        caption: 'Month starts on the 1st',
      ),
      StatTile(
        label: 'Saved this month',
        value: '0',
        unit: 'RSD',
        progress: 0,
        caption: 'No savings goal yet',
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 900 ? 3 : 1;
        return ListView(
          padding: const EdgeInsets.all(24),
          children: [
            GridView.count(
              crossAxisCount: columns,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: columns == 3 ? 1.7 : 2.6,
              children: tiles,
            ),
            const SizedBox(height: 16),
            const SectionCard(
              title: "Today's entries",
              child: Text(
                'Daily spending entries by category will appear here.',
              ),
            ),
          ],
        );
      },
    );
  }
}
