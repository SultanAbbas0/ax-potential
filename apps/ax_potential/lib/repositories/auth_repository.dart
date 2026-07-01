import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepository {
  static final SupabaseClient database = Supabase.instance.client;

  static String? getCurrentUserUID() {
    return database.auth.currentUser?.id;
  }

  static Future<void> signIn(String email, String password) {
    return database.auth.signInWithPassword(email: email, password: password);
  }
}
