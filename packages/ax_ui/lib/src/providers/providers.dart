// ignore_for_file: prefer-static-class
import 'package:ax_ui/src/repositories/plans_repository.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:tuple/tuple.dart';

final planLikeStateProivder =
    FutureProvider.autoDispose.family<bool, Tuple2>((ref, dataTuple) {
  return PlansRepository.planLikeState(dataTuple.item1, dataTuple.item2);
});
