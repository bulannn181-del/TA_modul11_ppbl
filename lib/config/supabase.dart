import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  static const String supabaseUrl = 'https://iqoqawhlcgvrxsqljoux.supabase.co';
  static const String supabaseKey =
      'sb_publishable_tXjk4xC4ZEgz7hGRMhjZPw_cnhx_AjI';

  static Future<void> initialize() async {
    await Supabase.initialize(url: supabaseUrl, publishableKey: supabaseKey);
  }

  static SupabaseClient get client => Supabase.instance.client;
}
