import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:store_app/core/presentation/widgets/app_message.dart';
import 'package:store_app/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:store_app/features/cart/presentation/bloc/cart_event.dart';
import 'package:store_app/features/locations/presentation/bloc/locations_bloc.dart';
import 'package:store_app/features/locations/presentation/bloc/locations_event.dart';
import 'package:store_app/features/main/presentation/widgets/bottom_nav_bar.dart';
import 'package:store_app/features/main/utils.dart';
import 'package:store_app/features/products/presentation/bloc/products_bloc.dart';
import 'package:store_app/features/products/presentation/bloc/products_event.dart';
import 'package:store_app/features/profile/presentation/bloc/profile_event.dart';

import '../../../app/di/injection.dart';
import '../../../core/data/services/geolocation_service_interface.dart';
import '../../profile/presentation/bloc/profile_bloc.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({
    super.key,
    required this.navigationShell,
    required this.state,
  });

  final StatefulNavigationShell navigationShell;
  final GoRouterState state;

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late ProfileBloc profileBloc;
  late ProductsBloc productsBloc;
  late LocationsBloc locationsBloc;
  final IGeolocationService geolocationService = getIt<IGeolocationService>();

  @override
  void initState() {
    profileBloc = context.read<ProfileBloc>();
    productsBloc = context.read<ProductsBloc>();
    locationsBloc = context.read<LocationsBloc>();
    profileBloc.add(
      UserProfileRequested(
        onProfileLoaded: () {
          context.read<CartBloc>().add(const CartFetched());
        },
      ),
    );
    productsBloc.add(const DataInitialized());
    locationsBloc.add(const LocationsFetched(loadSilent: false));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(MainScreenUtils.getAppBarTitle(context)),
        centerTitle: true,
        leading: MainScreenUtils.showBackButton(context)
            ? BackButton(
                style: IconButton.styleFrom(
                  backgroundColor: Colors.transparent,
                ),
                onPressed: () {
                  if (context.canPop()) {
                    context.pop();
                  }
                },
              )
            : null,
      ),
      body: SafeArea(child: widget.navigationShell),
      floatingActionButton: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, animation) {
          return ScaleTransition(
            scale: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutBack,
            ),
            child: FadeTransition(opacity: animation, child: child),
          );
        },
        child: MainScreenUtils.getFAB(
          context,
          state: widget.state,
          locationAction: () async {
            final granted = await geolocationService.requestPermission();

            if (granted) {
              await geolocationService.startTracking();
              locationsBloc.add(const LocationsFetched(loadSilent: true));
            }
            if (context.mounted) {
              AppMessage.info(
                context,
                message: 'Permission status granted: $granted',
              );
            }
          },
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      bottomNavigationBar: BottomNavBar(
        currentPage: widget.navigationShell.currentIndex,
        onItemTap: (index) {
          widget.navigationShell.goBranch(index);
        },
      ),
    );
  }
}
