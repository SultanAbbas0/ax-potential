import 'package:ax_ui/src/models/social_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'socials_view_model.freezed.dart';

@freezed
class SocialsViewModel with _$SocialsViewModel {
  static const List socials = [
    SocialModel(
      assetName: 'lib/src/assets/images/views.svg',
      text: '250',
    ),
    SocialModel(
      assetName: 'lib/src/assets/images/likes.svg',
      text: '240',
    ),
    SocialModel(
      assetName: 'lib/src/assets/images/shares.svg',
      text: '230',
    ),
    SocialModel(
      assetName: 'lib/src/assets/images/preview.svg',
      text: 'Preview',
    ),
  ];
  const factory SocialsViewModel() = _SocialsViewModel;
}
