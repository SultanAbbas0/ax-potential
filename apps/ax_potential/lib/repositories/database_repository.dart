import 'package:supabase_flutter/supabase_flutter.dart';

class DatabaseRepository {
  static final SupabaseClient database = Supabase.instance.client;

  static Future<List<Map<String, dynamic>>> getMajors() async {
    final List<Map<String, dynamic>> data =
        await database.from('majors').select();
    if (data.isEmpty) {
      return [];
    }
    return data;
  }

  static Future<List<Map<String, dynamic>>> getUniversities() async {
    final List<Map<String, dynamic>> data =
        await database.from('universities').select();
    if (data.isEmpty) {
      return [];
    }
    return data;
  }
}
