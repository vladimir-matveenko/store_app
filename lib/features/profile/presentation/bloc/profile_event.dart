import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:material_ui/material_ui.dart';

import '../../../products/domain/entity/app_image_entity.dart';

part 'profile_event.freezed.dart';

@freezed
class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.userProfileRequested({
    VoidCallback? onProfileLoaded,
  }) = UserProfileRequested;

  const factory ProfileEvent.createProfileRequested({
    required String firstName,
    required String lastName,
    required String username,
    required String email,
    required String password,
    required String role,
    required String avatarUrl,
  }) = CreateProfileRequested;

  const factory ProfileEvent.updateProfileRequested({
    required int userId,
    String? firstName,
    String? lastName,
    String? username,
    String? email,
    String? password,
    String? role,
  }) = UpdateProfileRequested;

  const factory ProfileEvent.imagePicked({Uint8List? bytes}) = ImagePicked;

  const factory ProfileEvent.imageRemoved({required AppImageEntity image}) =
      ImageRemoved;

  const factory ProfileEvent.disableSuccessRequested() =
      DisableSuccessRequested;

  const factory ProfileEvent.disableErrorRequested() = DisableErrorRequested;
}
