import 'package:flutter/material.dart';
import '../core/theme/streamly_theme.dart';
import '../features/dashboard/dashboard_screen.dart';

class StreamlyApp extends StatelessWidget {
  const StreamlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Streamly Gaming Studio',
      debugShowCheckedModeBanner: false,
      theme: StreamlyTheme.dark,
      home: const DashboardScreen(),
    );
  }
}
