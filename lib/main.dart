import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/core/providers/initialization_provider.dart';
import 'package:ibadah_quest/core/providers/theme_provider.dart';
import 'package:ibadah_quest/presentation/screens/main_screen.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Trigger initialization (seeding)
    ref.watch(initializationProvider);

    final themeData = ref.watch(currentThemeProvider);

    return MaterialApp(
      title: 'Ibadah Quest',
      theme: themeData,
      home: const MainScreen(),
    );
  }
}
