import 'package:material_ui/material_ui.dart';

import 'home_shell.dart';
import 'theme.dart';

class FTrackerApp extends StatelessWidget {
  const FTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'F-Tracker',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      home: const HomeShell(),
    );
  }
}
