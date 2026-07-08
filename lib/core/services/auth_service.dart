import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../theme/app_theme_data.dart';
import 'supabase_service.dart';

class AuthService extends ChangeNotifier {
  final SupabaseClient _client = SupabaseService.client;

  AuthService() {
    _client.auth.onAuthStateChange.listen((_) => notifyListeners());
  }

  User? get currentUser => _client.auth.currentUser;
  bool get isLoggedIn => currentUser != null;

  Future<AuthResponse> register({
    required String email,
    required String password,
    required String displayName,
  }) async {
    // Profile otomatis dibuat oleh database trigger (handle_new_user),
    // jadi di sini kita cukup daftar akunnya saja.
    return _client.auth.signUp(
      email: email,
      password: password,
      data: {'display_name': displayName},
    );
  }

  Future<AuthResponse> login({required String email, required String password}) {
    return _client.auth.signInWithPassword(email: email, password: password);
  }

  Future<void> logout() => _client.auth.signOut();

  Future<Map<String, dynamic>?> fetchProfile() async {
    final uid = currentUser?.id;
    if (uid == null) return null;
    return _client.from('profiles').select().eq('id', uid).maybeSingle();
  }

  Future<void> updateDisplayName(String name) async {
    final uid = currentUser?.id;
    if (uid == null) return;
    await _client.from('profiles').update({'display_name': name}).eq('id', uid);
  }

  Future<void> updateThemePreference(MindLogThemeId id) async {
    final uid = currentUser?.id;
    if (uid == null) return;
    await _client.from('profiles').update({'theme_id': id.name}).eq('id', uid);
  }
}