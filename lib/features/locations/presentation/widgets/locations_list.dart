import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:store_app/core/presentation/widgets/scroll_up_wrapper.dart';
import 'package:store_app/features/locations/domain/entity/location_entity.dart';
import 'package:store_app/features/locations/presentation/bloc/locations_bloc.dart';
import 'package:store_app/features/locations/presentation/bloc/locations_event.dart';

import '../../../../core/presentation/widgets/app_loader.dart';
import '../bloc/locations_state.dart';

class LocationsList extends StatefulWidget {
  const LocationsList({super.key});

  @override
  State<LocationsList> createState() => _LocationsListState();
}

class _LocationsListState extends State<LocationsList> {
  late LocationsBloc bloc;
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    bloc = context.read<LocationsBloc>();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocationsBloc, LocationsState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const AppLoader();
        }
        if (state.locations.isEmpty) {
          return Column(
            children: [
              Text(bloc.data.runtimeType.toString()),
              Text(bloc.data.toString()),
            ],
          );
        }
        return ScrollUpWrapper(
          controller: _scrollController,
          child: ListView.separated(
            controller: _scrollController,
            itemCount: state.locations.length,
            physics: const ClampingScrollPhysics(),
            padding: const .symmetric(horizontal: 16.0),
            itemBuilder: (context, index) {
              final location = state.locations[index];
              final isSelected = location == state.selectedLocation;
              return ListItem(
                key: ValueKey(location.id),
                isSelected: isSelected,
                onTap: () {
                  if (isSelected) {
                    bloc.add(const LocationSelected(null));
                  } else {
                    bloc.add(LocationSelected(location));
                  }
                },
                location: location,
              );
            },
            separatorBuilder: (context, index) => const SizedBox(height: 8.0),
          ),
        );
      },
    );
  }
}

class ListItem extends StatelessWidget {
  const ListItem({
    super.key,
    required this.location,
    this.isSelected = false,
    required this.onTap,
  });

  final LocationEntity location;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const .all(12.0),
        decoration: BoxDecoration(
          borderRadius: .circular(8.0),
          border: isSelected
              ? .all(color: Theme.of(context).primaryColor)
              : .all(color: Theme.of(context).unselectedWidgetColor),
          color: isSelected ? Theme.of(context).unselectedWidgetColor : null,
        ),
        child: Column(
          spacing: 8.0,
          mainAxisSize: .min,
          mainAxisAlignment: .spaceBetween,
          crossAxisAlignment: .start,
          children: [
            Text(location.name, style: textTheme.titleMedium, softWrap: true),
            Text(
              location.description,
              style: textTheme.bodyMedium,
              softWrap: true,
            ),
            Text(
              '${'locationsScreen.latitude'.tr()} ${location.latitude},',
              style: textTheme.bodyMedium,
              softWrap: true,
            ),
            Text(
              '${'locationsScreen.longitude'.tr()} ${location.longitude}',
              style: textTheme.bodyMedium,
              softWrap: true,
            ),
            if (location.distance != null)
              Text(
                '${location.distance} ${'locationsScreen.kmFromYou'.tr()}',
                style: textTheme.bodyMedium,
              ),
          ],
        ),
      ),
    );
  }
}
