import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:store_app/app/constants/app_enums.dart';

import '../../../../core/presentation/widgets/custom_dropdown_menu.dart';
import '../../utils.dart';

class RoleSelector extends StatefulWidget {
  const RoleSelector({super.key, required this.onChanged, this.initialRole});

  final UserRole? initialRole;
  final Function(UserRole) onChanged;

  @override
  State<RoleSelector> createState() => _RoleSelectorState();
}

class _RoleSelectorState extends State<RoleSelector> {
  late UserRole dropdownValue;
  late UserRole initialValue;
  late TextTheme textTheme;

  @override
  void initState() {
    super.initState();
    initialValue = widget.initialRole ?? UserRole.user;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    dropdownValue = initialValue;
    textTheme = Theme.of(context).textTheme;
  }

  @override
  Widget build(BuildContext context) {
    return CustomDropdownMenu<UserRole>(
      key: ValueKey(context.locale),
      initialValue: initialValue,
      leadingIcon: Padding(
        padding: const .only(left: 4.0),
        child: ProfileUtils.getRoleIcon(dropdownValue),
      ),
      onChanged: (value) {
        if (value != null) {
          setState(() {
            dropdownValue = value;
            widget.onChanged(value);
          });
        }
      },
      entries: <DropdownMenuEntry<UserRole>>[
        DropdownMenuEntry<UserRole>(
          value: UserRole.user,
          label: 'createProfileScreen.userRoles.user'.tr(),
          leadingIcon: ProfileUtils.getRoleIcon(UserRole.user),
          labelWidget: Text(
            'createProfileScreen.userRoles.user'.tr(),
            style: textTheme.bodyMedium,
          ),
        ),
        DropdownMenuEntry<UserRole>(
          value: UserRole.moderator,
          label: 'createProfileScreen.userRoles.moderator'.tr(),
          leadingIcon: ProfileUtils.getRoleIcon(UserRole.moderator),
          labelWidget: Text(
            'createProfileScreen.userRoles.moderator'.tr(),
            style: textTheme.bodyMedium,
          ),
        ),
        DropdownMenuEntry<UserRole>(
          value: UserRole.admin,
          label: 'createProfileScreen.userRoles.admin'.tr(),
          leadingIcon: ProfileUtils.getRoleIcon(UserRole.admin),
          labelWidget: Text(
            'createProfileScreen.userRoles.admin'.tr(),
            style: textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}
