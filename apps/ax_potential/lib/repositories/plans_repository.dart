import 'package:supabase_flutter/supabase_flutter.dart';

class PlansRepository {
  static final SupabaseClient database = Supabase.instance.client;

  static Future<List<String?>?> plansTitles() async {
    final List<Map<String, dynamic>> titles =
        await database.from('plans').select('title');
    return titles.isEmpty
        ? null
        : titles.map((item) => item['title'].toString()).toList();
  }

  static Future<bool> checkPlanExist(String code) async {
    final List data = await database.from('plans').select().eq('code', code);
    return data.isEmpty ? false : true;
  }

  static Future<Map<String, dynamic>?> getPlan(String code) async {
    final List data = await database
        .from('plans')
        .select('*, universities(*),majors(*)')
        .eq('code', code);

    return data.isEmpty ? null : data.first;
  }

  static Future getFilteredPlans(
    universityFilter,
    majorFilter,
  ) async {
    List data = [];

    if (universityFilter == 'Any' && majorFilter != 'Any') {
      data = await database
          .from('plans')
          .select(
            '*,universities(*), majors!inner(*) ',
          )
          .eq('majors.name', majorFilter);
    } else if (majorFilter == 'Any' && universityFilter != 'Any') {
      data = await database
          .from('plans')
          .select(
            '*,universities!inner(*), majors(*) ',
          )
          .eq('universities.name', universityFilter);
    } else if (majorFilter != 'Any' && universityFilter != 'Any') {
      data = await database
          .from('plans')
          .select(
            '*,universities!inner(*), majors!inner(*) ',
          )
          .eq('universities.name', universityFilter)
          .eq('majors.name', majorFilter);
    } else {
      data = await database.from('plans').select(
            '*,universities(*), majors(*)',
          );
    }

    if (data.isEmpty) {
      return null;
    }

    return data;
  }
}
