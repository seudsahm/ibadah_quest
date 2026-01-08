import 'package:flutter/material.dart';
import 'package:ibadah_quest/presentation/navigation/main_navigation_shell.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/core/providers/initialization_provider.dart';
import 'package:ibadah_quest/core/providers/theme_provider.dart';
import 'package:ibadah_quest/core/sync/supabase_client_provider.dart';
import 'package:ibadah_quest/features/family/presentation/screens/onboarding_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Supabase if credentials are provided
  if (SupabaseConfig.url != 'YOUR_SUPABASE_URL') {
    await Supabase.initialize(
      url: SupabaseConfig.url,
      anonKey: SupabaseConfig.anonKey,
    );
  }

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeData = ref.watch(currentThemeProvider);

    return MaterialApp(
      title: 'Ibadah Quest',
      theme: themeData,
      home: const AppRoot(), // No forced download, go directly to app
    );
  }
}

/// The actual application shell that runs after assets are confirmed.
class AppRoot extends ConsumerWidget {
  const AppRoot({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final init = ref.watch(initializationProvider);

    return init.when(
      data: (needsOnboarding) {
        if (needsOnboarding) {
          return const OnboardingScreen();
        }
        // ACTIVATED: The Eternal Ascension UI Shell
        return const MainNavigationShell();
      },
      loading: () => const Scaffold(
        backgroundColor: Color(0xFF1E1E2C),
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (e, stack) => Scaffold(
        body: Center(child: Text('Initialization Error: $e')),
      ),
    );
  }
}
