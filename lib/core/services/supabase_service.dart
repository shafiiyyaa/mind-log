import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  static const String url = 'https://pwcfdrqmgpkkcmwbeuvm.supabase.co';
  static const String anonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InB3Y2ZkcnFtZ3Bra2Ntd2JldXZtIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODM0MzQ5ODYsImV4cCI6MjA5OTAxMDk4Nn0.SBIU0B_oEIEQiJlCtDh6ArjI_A-ctHnfoabMWXDFW8M';
}

class SupabaseService {
  static Future<void> init() async {
    await Supabase.initialize(url: SupabaseConfig.url, anonKey: SupabaseConfig.anonKey);
  }

  static SupabaseClient get client => Supabase.instance.client;
}