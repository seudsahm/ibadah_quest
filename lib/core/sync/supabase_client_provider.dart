import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'supabase_client_provider.g.dart';

/// Check if Supabase credentials are configured.
bool get isSupabaseConfigured => SupabaseConfig.url != 'YOUR_SUPABASE_URL';

/// Checks if Supabase is ready to use
bool isSupabaseReady() {
  if (!isSupabaseConfigured) return false;
  try {
    Supabase.instance.client;
    return true;
  } catch (e) {
    return false;
  }
}

/// Provides the Supabase client instance.
/// Initialize Supabase in main.dart before runApp.
@Riverpod(keepAlive: true)
SupabaseClient supabaseClient(SupabaseClientRef ref) {
  // This assumes Supabase.initialize() was called in main.dart
  return Supabase.instance.client;
}

/// Configuration for Supabase.
/// Replace these with your actual Supabase project credentials.
class SupabaseConfig {
  /// The Supabase project URL.
  /// Example: 'https://yourproject.supabase.co'
  static const String url = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'YOUR_SUPABASE_URL',
  );

  /// The Supabase anonymous key.
  /// Example: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...'
  static const String anonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue: 'YOUR_SUPABASE_ANON_KEY',
  );
}
