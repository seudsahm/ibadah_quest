import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/core/providers/initialization_provider.dart';
import 'package:ibadah_quest/core/providers/theme_provider.dart';
import 'package:ibadah_quest/core/sync/supabase_client_provider.dart';
import 'package:ibadah_quest/features/family/presentation/screens/onboarding_screen.dart';
import 'package:ibadah_quest/presentation/screens/main_screen.dart';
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
    final init = ref.watch(initializationProvider);
    final themeData = ref.watch(currentThemeProvider);

    return MaterialApp(
      title: 'Ibadah Quest',
      theme: themeData,
      home: init.when(
        data: (needsOnboarding) {
          if (needsOnboarding) {
            return const OnboardingScreen();
          }
          return const MainScreen();
        },
        loading: () => const Scaffold(
          backgroundColor: Color(0xFF1A1A2E),
          body: Center(child: CircularProgressIndicator()),
        ),
        error: (e, stack) => Scaffold(
          body: Center(child: Text('Initialization Error: $e')),
        ),
      ),
    );
  }
}
