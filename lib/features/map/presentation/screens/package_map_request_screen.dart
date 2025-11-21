import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/map_cubit.dart';
import '../cubit/map_state.dart';
import '../widgets/map_loading_widget.dart';
import '../widgets/map_error_widget.dart';
import '../widgets/map_view_widget.dart';

class PackageMapRequestScreen extends StatelessWidget {
  const PackageMapRequestScreen({super.key, required this.packageEntity});
  final PackageEntity packageEntity;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MapCubit, MapState>(
      builder: (context, state) {
        return state.when(
          initial: () => const MapLoadingWidget(),
          loading: () => const MapLoadingWidget(),
          loaded:
              (routePoints) => MapViewWidget(
                packageEntity: packageEntity,
                mapController: MapController(),
                routePoints: routePoints,
                myLocation: MapCubit.myLocation,
                packageLocation: MapCubit.packageLocation,
                destinationLocation: MapCubit.destinationLocation,
              ),
          error:
              (message) => MapErrorWidget(
                message: message,
                onRetry: () {
                  context.read<MapCubit>().fetchRoute();
                },
              ),
        );
      },
    );
  }
}
