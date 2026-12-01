import 'package:material_ui/material_ui.dart';

import 'widgets.dart';

/// Temporary content for screens that are not built yet.
class PlaceholderView extends StatelessWidget {
  const PlaceholderView({super.key, required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        SectionCard(
          title: 'Coming soon',
          child: Row(
            children: [
              Icon(icon, size: 20),
              const SizedBox(width: 12),
              Expanded(child: Text(text)),
            ],
          ),
        ),
      ],
    );
  }
}
