import 'package:material_ui/material_ui.dart';

import '../features/daily/daily_screen.dart';
import '../features/monthly_plan/monthly_plan_screen.dart';
import '../features/savings/savings_screen.dart';
import '../features/settings/settings_screen.dart';
import '../features/statistics/statistics_screen.dart';
import 'theme.dart';

/// Main navigation: a numbered sidebar on wide screens (web), a bottom bar
/// on phones.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _Destination {
  const _Destination(this.group, this.label, this.icon, this.screen);
  final String group;
  final String label;
  final IconData icon;
  final Widget screen;
}

const _destinations = [
  _Destination('Overview', 'Daily', Icons.receipt_long, DailyScreen()),
  _Destination(
    'Overview',
    'Monthly plan',
    Icons.table_chart_outlined,
    MonthlyPlanScreen(),
  ),
  _Destination('Overview', 'Statistics', Icons.show_chart, StatisticsScreen()),
  _Destination('Planning', 'Savings', Icons.savings_outlined, SavingsScreen()),
  _Destination('System', 'Settings', Icons.settings_outlined, SettingsScreen()),
];

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  void _select(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    final current = _destinations[_index];
    final wide = MediaQuery.sizeOf(context).width >= 720;

    final body = Scaffold(
      appBar: AppBar(title: Text(current.label), toolbarHeight: 72),
      body: current.screen,
    );

    if (wide) {
      return Scaffold(
        body: Row(
          children: [
            _Sidebar(selected: _index, onSelect: _select),
            const VerticalDivider(width: 1),
            Expanded(child: body),
          ],
        ),
      );
    }

    return Scaffold(
      body: body,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _select,
        destinations: [
          for (final d in _destinations)
            NavigationDestination(icon: Icon(d.icon), label: d.label),
        ],
      ),
    );
  }
}

class _Sidebar extends StatelessWidget {
  const _Sidebar({required this.selected, required this.onSelect});

  final int selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final children = <Widget>[
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'F-Tracker',
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text(
              'BUDGET // V0.1',
              style: monoStyle(
                size: 10,
                color: scheme.secondary,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
      ),
      const Divider(),
    ];

    String? group;
    for (var i = 0; i < _destinations.length; i++) {
      final d = _destinations[i];
      if (d.group != group) {
        group = d.group;
        children.add(
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
            child: Text(
              group.toUpperCase(),
              style: monoStyle(
                size: 10,
                color: scheme.secondary,
                letterSpacing: 1.6,
              ),
            ),
          ),
        );
      }
      children.add(
        _SidebarItem(
          number: (i + 1).toString().padLeft(2, '0'),
          label: d.label,
          selected: i == selected,
          onTap: () => onSelect(i),
        ),
      );
    }

    return SizedBox(width: 220, child: ListView(children: children));
  }
}

class _SidebarItem extends StatelessWidget {
  const _SidebarItem({
    required this.number,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String number;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final fg = selected ? scheme.onPrimary : scheme.onSurface;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      child: Material(
        color: selected ? scheme.primary : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
        child: InkWell(
          borderRadius: BorderRadius.circular(6),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            child: Row(
              children: [
                Text(
                  number,
                  style: monoStyle(
                    size: 11,
                    color: selected ? fg : scheme.secondary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    label,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: fg, fontSize: 14),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
