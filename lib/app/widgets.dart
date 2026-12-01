import 'package:material_ui/material_ui.dart';

import 'theme.dart';

/// Small uppercase monospace label, e.g. "OVERVIEW" or "WEEKLY SPENDING".
class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: monoStyle(
        size: 11,
        weight: FontWeight.w600,
        letterSpacing: 1.6,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }
}

/// Bordered card with a section label and a divider under it.
class SectionCard extends StatelessWidget {
  const SectionCard({
    super.key,
    required this.title,
    required this.child,
    this.trailing,
  });

  final String title;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(child: SectionLabel(title)),
                ?trailing,
              ],
            ),
            const SizedBox(height: 12),
            const Divider(),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}

/// Stat tile: label, big monospace number, unit, progress bar, caption.
class StatTile extends StatelessWidget {
  const StatTile({
    super.key,
    required this.label,
    required this.value,
    required this.unit,
    required this.progress,
    this.caption,
  });

  final String label;
  final String value;
  final String unit;
  final double progress;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.secondary;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionLabel(label),
            const SizedBox(height: 6),
            Text(value, style: monoStyle(size: 28)),
            Text(unit, style: monoStyle(size: 11, color: muted)),
            const SizedBox(height: 14),
            ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: LinearProgressIndicator(value: progress),
            ),
            if (caption != null) ...[
              const SizedBox(height: 10),
              Text(caption!, style: monoStyle(size: 11)),
            ],
          ],
        ),
      ),
    );
  }
}
