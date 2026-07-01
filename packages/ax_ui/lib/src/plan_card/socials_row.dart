import 'package:ax_ui/src/models/social_model.dart';
import 'package:ax_ui/src/plan_card/custom_divider.dart';
import 'package:ax_ui/src/providers/providers.dart';
import 'package:ax_ui/src/repositories/auth_repository.dart';
import 'package:ax_ui/src/repositories/plans_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:tuple/tuple.dart';
import 'package:ax_ui/src/plan_card/social.dart';

class SocialsRow extends HookConsumerWidget {
  const SocialsRow({
    required this.planID,
    required this.views,
    required this.likes,
    required this.shares,
    super.key,
  });
  final int planID;
  final int views;
  final int likes;
  final int shares;

  void like(incrementLikes, likeState, currentUser) async {
    incrementLikes.value = incrementLikes.value - 1;
    likeState.value = false;
    await PlansRepository.likeUnlikePlan(planID, currentUser, false);
  }

  void unlike(incrementLikes, likeState, currentUser) async {
    incrementLikes.value = incrementLikes.value + 1;
    likeState.value = true;
    await PlansRepository.likeUnlikePlan(planID, currentUser, true);
  }

  @override
  Widget build(BuildContext context, ref) {
    final likeState = useState(false);
    final incrementLikes = useState(0);
    ref.listen(
      planLikeStateProivder(Tuple2(planID, AuthRepository.getCurrentUserUID())),
      (previous, next) {
        likeState.value = next.requireValue;
      },
    );

    return Container(
      height: 20.h,
      margin: EdgeInsets.only(top: 17.5.h),
      child: Row(children: [
        SizedBox(width: 16.w),
        Social(
          socialModel: SocialModel(
            assetName: 'lib/src/assets/images/views.svg',
            text: views.toString(),
          ),
        ),
        const CustomDivider(),
        GestureDetector(
          onTap: () {
            final currentUser = AuthRepository.getCurrentUserUID();
            if (likeState.value) {
              like(incrementLikes, likeState, currentUser);
            } else {
              unlike(incrementLikes, likeState, currentUser);
            }
          },
          child: Social(
            socialModel: SocialModel(
              assetName: 'lib/src/assets/images/likes.svg',
              text: (likes + incrementLikes.value).toString(),
            ),
            iconColor: likeState.value ? const Color(0xFFDF696A) : null,
          ),
        ),
        const CustomDivider(),
        Social(
          socialModel: SocialModel(
            assetName: 'lib/src/assets/images/shares.svg',
            text: shares.toString(),
          ),
        ),
        const Expanded(
          child: Social(
            socialModel: SocialModel(
              assetName: 'lib/src/assets/images/preview.svg',
              text: 'Preview',
            ),
            textColor: Colors.white,
          ),
        ),
        SizedBox(width: 8.w),
      ]),
    );
  }
}
