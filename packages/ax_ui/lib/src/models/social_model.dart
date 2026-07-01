import 'package:freezed_annotation/freezed_annotation.dart';

part 'social_model.freezed.dart';

@freezed
class SocialModel with _$SocialModel {
  const factory SocialModel({
    required String assetName,
    required String text,
  }) = _SocialModel;
}
