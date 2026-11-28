import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:store_app/core/data/services/image_service.dart';
import 'package:store_app/core/domain/usecases/usecase.dart';
import 'package:store_app/core/error/failure.dart';
import 'package:store_app/features/profile/domain/usecases/update_profile_usecase.dart';
import 'package:store_app/features/profile/presentation/bloc/profile_event.dart';
import 'package:store_app/features/profile/presentation/bloc/profile_state.dart';

import '../../../../core/data/services/auth_session_manager.dart';
import '../../../products/domain/entity/app_image_entity.dart';
import '../../../products/domain/entity/image_entity.dart';
import '../../../products/domain/usecases/upload_image_usecase.dart';
import '../../domain/usecases/create_profile_usecase.dart';
import '../../domain/usecases/get_user_profile_usecase.dart';

@lazySingleton
class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc(
    this._getUserProfileUseCase,
    this._createProfileUseCase,
    this._uploadImageUseCase,
    this._updateProfileUseCase,
    this._sessionManager,
  ) : super(const ProfileState()) {
    on<ProfileEvent>((event, emit) async {
      await event.map(
        createProfileRequested: (e) => _onCreateProfileRequested(e, emit),
        updateProfileRequested: (e) => _onUpdateProfileRequested(e, emit),
        userProfileRequested: (e) => _onUserProfileRequested(e, emit),
        disableErrorRequested: (e) => _onErrorDisabled(e, emit),
        disableSuccessRequested: (e) => _onSuccessDisabled(e, emit),
        imagePicked: (e) => _onImagePicked(e, emit),
        imageRemoved: (e) => _onImageRemoved(e, emit),
      );
    });
  }

  final CreateProfileUseCase _createProfileUseCase;
  final UpdateProfileUseCase _updateProfileUseCase;
  final GetUserProfileUseCase _getUserProfileUseCase;
  final UploadImageUseCase _uploadImageUseCase;
  final AuthSessionManager _sessionManager;

  Future<void> _onCreateProfileRequested(
    CreateProfileRequested event,
    Emitter<ProfileState> emit,
  ) async {
    if (state.avatar == null) {
      emit(state.copyWith(error: 'createProfileScreen.addAvatar'.tr()));
      return;
    }

    emit(state.copyWith(isLoading: true));

    final imageResult = await _uploadImageUseCase(
      UploadImageParams(image: state.avatar!),
    );

    final image = imageResult.fold((failure) {
      emit(state.copyWith(error: 'errors.serverError'.tr(), isLoading: false));

      return null;
    }, (image) => image);

    if (image == null) return;

    final result = await _createProfileUseCase(
      CreateProfileParams(
        firstName: event.firstName,
        lastName: event.lastName,
        userName: event.username,
        email: event.email,
        password: event.password,
        role: event.role,
        avatarUrl: image.location,
      ),
    );

    result.fold(
      (failure) {
        String message = 'errors.serverError'.tr();

        if (failure is InvalidCredentialsFailure) {
          message = 'errors.accessTokenInvalid'.tr();
        } else if (failure is UnknownFailure &&
            failure.message?.isNotEmpty == true) {
          message = failure.message!;
        }

        emit(state.copyWith(error: message, isLoading: false));
      },
      (success) {
        emit(state.copyWith(createdSuccessful: success, isLoading: false));
      },
    );
  }

  Future<void> _onUpdateProfileRequested(
    UpdateProfileRequested event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    ImageEntity? image;

    if (state.avatar != null) {
      final imageResult = await _uploadImageUseCase(
        UploadImageParams(image: state.avatar!),
      );

      image = imageResult.fold((failure) {
        emit(
          state.copyWith(error: 'errors.serverError'.tr(), isLoading: false),
        );

        return null;
      }, (image) => image);
    }

    final result = await _updateProfileUseCase(
      UpdateProfileParams(
        userId: event.userId,
        firstName: event.firstName,
        lastName: event.lastName,
        userName: event.username,
        email: event.email,
        password: event.password,
        role: event.role,
        avatarUrl: image?.location,
      ),
    );

    result.fold(
      (failure) {
        String message = 'errors.serverError'.tr();

        if (failure is InvalidCredentialsFailure) {
          message = 'errors.accessTokenInvalid'.tr();
        } else if (failure is UnknownFailure &&
            failure.message?.isNotEmpty == true) {
          message = failure.message!;
        }

        emit(state.copyWith(error: message, isLoading: false));
      },
      (success) {
        emit(state.copyWith(updatedSuccessful: success, isLoading: false));
      },
    );
  }

  Future<void> _onUserProfileRequested(
    UserProfileRequested event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(isLoading: state.user == null));
    final result = await _getUserProfileUseCase(NoParams());
    result.fold(
      (l) {
        String message = 'errors.serverError'.tr();
        if (l is InvalidCredentialsFailure) {
          message = 'errors.accessTokenInvalid'.tr();
        }
        emit(state.copyWith(error: message, isLoading: false));

        /// we use _sessionManager to logout if the user was deleted from the DB
        /// because API doesn't process the wrong token case
        _sessionManager.notifySessionExpired();
      },
      (r) {
        emit(state.copyWith(user: r, isLoading: false));
      },
    );
  }

  Future<void> _onImagePicked(
    ImagePicked event,
    Emitter<ProfileState> emit,
  ) async {
    if (state.isAvatarLoading) return;
    AppImageEntity? avatar;

    emit(state.copyWith(isAvatarLoading: true));
    if (event.bytes != null) {
      avatar = await ImageService.processCameraImage(event.bytes!);
    } else {
      avatar = await ImageService.getImageFromGallery();
    }

    if (avatar != null) {
      emit(state.copyWith(avatar: avatar, isAvatarLoading: false));
    } else {
      emit(state.copyWith(isAvatarLoading: false));
      return;
    }
  }

  /// Remove selected image from the memory
  Future<void> _onImageRemoved(
    ImageRemoved event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(avatar: null));
  }

  Future<void> _onErrorDisabled(
    DisableErrorRequested event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(error: null));
  }

  Future<void> _onSuccessDisabled(
    DisableSuccessRequested event,
    Emitter<ProfileState> emit,
  ) async {
    emit(
      state.copyWith(
        createdSuccessful: false,
        updatedSuccessful: false,
        avatar: null,
      ),
    );
  }
}
