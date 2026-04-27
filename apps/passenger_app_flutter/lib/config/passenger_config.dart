import 'package:flutter/foundation.dart';

class PassengerConfig {
  PassengerConfig._();

  static const String _supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const String _supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
  );

  static String get supabaseUrl => _supabaseUrl;
  static String get supabaseAnonKey => _supabaseAnonKey;
  static bool get hasSupabaseConfig =>
      supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty;

  static String safeSummary() {
    final keyLen = supabaseAnonKey.length;
    return 'urlLoaded=${supabaseUrl.isNotEmpty}, anonKeyLength=$keyLen, debug=$kDebugMode';
  }
}
