import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:store_app/app/constants/app_enums.dart';
import 'package:store_app/features/products/domain/entity/app_image_entity.dart';

import '../../../../app/routes/pages.dart';
import '../../../../core/presentation/widgets/app_dialog.dart';
import '../../../../core/presentation/widgets/get_image_dialog.dart';
import '../../../../core/presentation/widgets/scrolled_wrapper.dart';
import '../../../../core/presentation/widgets/user_avatar.dart';
import '../../domain/entity/user_entity.dart';
import '../bloc/profile_bloc.dart';
import '../bloc/profile_event.dart';
import '../widgets/create_profile_form.dart';
import '../widgets/profile_screen_wrapper.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late ProfileBloc bloc;
  late UserEntity profile;
  AppImageEntity? avatar;
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _userNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _roleController = TextEditingController();
  final obscure = ValueNotifier<bool>(true);
  bool jobDone = false;

  void _onSave() {
    final newProfile = UserEntity(
      id: profile.id,
      firstName: _firstNameController.text.trim(),
      lastName: _lastNameController.text.trim(),
      username: _userNameController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text.trim(),
      role: _roleController.text == UserRole.admin.name
          ? UserRole.admin
          : UserRole.user,
      image: avatar != null ? 'new' : profile.image,
    );

    final changed = newProfile != profile;

    if (changed) {
      final firstName = profile.firstName != newProfile.firstName
          ? newProfile.firstName
          : null;
      final lastName = profile.lastName != newProfile.lastName
          ? newProfile.lastName
          : null;
      final username = profile.username != newProfile.username
          ? newProfile.username
          : null;
      final email = profile.email != newProfile.email ? newProfile.email : null;
      final password = profile.password != newProfile.password
          ? newProfile.password
          : null;
      final role = profile.role != newProfile.role
          ? newProfile.role.name
          : null;
      bloc.add(
        ProfileEvent.updateProfileRequested(
          userId: profile.id,
          firstName: firstName,
          lastName: lastName,
          username: username,
          email: email,
          password: password,
          role: role,
        ),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    bloc = context.read<ProfileBloc>();
    profile = bloc.state.user!;
    _firstNameController.text = profile.firstName;
    _lastNameController.text = profile.lastName;
    _userNameController.text = profile.username;
    _passwordController.text = profile.password;
    _emailController.text = profile.email;
    _roleController.text = profile.role.name;
  }

  @override
  void deactivate() {
    bloc.add(const DisableSuccessRequested());
    super.deactivate();
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _userNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _roleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ColoredBox(
      color: theme.scaffoldBackgroundColor,
      child: ProfileScreenWrapper(
        successMessage: 'editProfileScreen.updated'.tr(),
        buildBody: (context, state) {
          final isLoading = state.isLoading;
          final isBlocked = jobDone;
          avatar = state.avatar;

          return ScrolledWrapper(
            child: CreateProfileForm(
              currentAvatar: Stack(
                alignment: .center,
                children: [
                  UserAvatar(
                    avatar: profile.image,
                    size: 160.0,
                    firstName: profile.firstName,
                    lastName: profile.lastName,
                  ),
                  const Icon(Icons.add_photo_alternate_outlined, size: 32.0),
                ],
              ),
              isFormActive: !isLoading && !isBlocked,
              isLoading: isLoading,
              isAvatarLoading: state.isAvatarLoading,
              formKey: _formKey,
              firstNameController: _firstNameController,
              lastNameController: _lastNameController,
              userNameController: _userNameController,
              emailController: _emailController,
              passwordController: _passwordController,
              onSaveTapped: _onSave,
              mainButtonText: 'editProfileScreen.btnSave'.tr(),
              obscure: obscure,
              initialRole: state.user?.role,
              onObscureChanged: (value) {
                obscure.value = value;
              },
              onRoleChanged: (role) {
                _roleController.text = role.name;
              },
              image: state.avatar,
              onAddImageTapped: () {
                if (kIsWeb) {
                  bloc.add(const ImagePicked());
                } else {
                  AppDialog.empty(
                    context,
                    content: GetImageDialog(
                      onCameraTapped: () async {
                        final bytes = await context.push<Uint8List>(
                          Pages.camera,
                        );

                        if (bytes != null) {
                          bloc.add(ImagePicked(bytes: bytes));
                        }
                      },
                      onGalleryTapped: () {
                        bloc.add(const ImagePicked());
                      },
                    ),
                  );
                }
              },
              onDeleteTap: () {
                if (state.avatar != null && !state.isLoading && !jobDone) {
                  bloc.add(ImageRemoved(image: state.avatar!));
                }
              },
            ),
          );
        },
        onJobDone: () {
          jobDone = true;
        },
        onSuccess: () {
          bloc.add(const UserProfileRequested());
          context.pop();
        },
      ),
    );
  }
}
