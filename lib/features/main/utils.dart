import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:store_app/app/constants/app_strings.dart';

import '../../app/routes/pages.dart';

@immutable
class MainScreenUtils {
  const MainScreenUtils._();

  static String getAppBarTitle(BuildContext context) {
    final location = GoRouterState.of(context).uri;
    if (location.pathSegments.length == 2) {
      if (location.pathSegments.first == 'products') {
        if (location.pathSegments.last == Pages.addProduct) {
          return 'addProductScreen.screenName'.tr();
        }
        return 'productScreen.screenName'.tr();
      } else if (location.pathSegments.first == 'users') {
        return 'userScreen.screenName'.tr();
      } else if (location.pathSegments.first == 'profile') {
        if (location.pathSegments.last == Pages.editProfile) {
          return 'editProfileScreen.screenName'.tr();
        }
      }
    }
    return switch (location.toString()) {
      Pages.products => 'productsScreen.screenName'.tr(),
      Pages.users => 'usersScreen.screenName'.tr(),
      Pages.locations => 'locationsScreen.screenName'.tr(),
      Pages.profile => 'profileScreen.screenName'.tr(),
      _ => '',
    };
  }

  static bool showBackButton(BuildContext context) {
    final uri = GoRouterState.of(context).uri;
    return uri.pathSegments.length > 1;
  }

  static Widget? getFAB(
    BuildContext context, {
    required VoidCallback locationAction,
    required GoRouterState state,
  }) {
    final location = state.uri.path;
    return switch (location) {
      Pages.products => FloatingActionButton(
        onPressed: () {
          context.go('${Pages.products}/${Pages.addProduct}');
        },
        child: SvgPicture.asset(
          AppStrings.bag,
          colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
        ),
      ),
      Pages.users => FloatingActionButton(
        onPressed: () {
          context.push(Pages.createUser);
        },
        child: const Icon(Icons.person_add),
      ),
      Pages.locations =>
        kIsWeb
            ? FloatingActionButton(
                onPressed: locationAction,
                child: const Icon(Icons.location_searching),
              )
            : null,
      _ => null,
    };
  }
}
