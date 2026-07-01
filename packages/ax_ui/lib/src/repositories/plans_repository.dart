import 'package:supabase_flutter/supabase_flutter.dart';

class PlansRepository {
  static final SupabaseClient database = Supabase.instance.client;

  static Future<void> likeUnlikePlan(int planID, String userUID, bool like) {
    return Future(() async {
      if (like) {
        await database.rpc('like', params: {'row_id': planID});
      } else {
        await database.rpc('unlike', params: {'row_id': planID});
      }
      await database
          .from('plan_likes')
          .upsert({'plan_id': planID, 'user_uid': userUID, 'liked': like});
    });
  }

  static Future<bool> planLikeState(int planID, String userUID) async {
    final List data = await database
        .from('plan_likes')
        .select()
        .eq('plan_id', planID)
        .eq('user_uid', userUID);

    return (data.isEmpty || data.first['liked'] == false) ? false : true;
  }
}
