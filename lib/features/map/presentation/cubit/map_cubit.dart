import 'package:courier_app/features/map/data/repositories/map_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:latlong2/latlong.dart';
import 'map_state.dart';

class MapCubit extends Cubit<MapState> {
  final MapRepository _mapRepository;

  // 3 Main Locations on actual streets in Mansoura, Egypt:
  static final myLocation = LatLng(31.0364, 31.3777);
  static final packageLocation = LatLng(31.0420, 31.3820);
  static final destinationLocation = LatLng(31.0490, 31.3900);

  MapCubit(this._mapRepository) : super(const MapState.initial()) {
    // Fetch route automatically when cubit is created
    fetchRoute();
  }

  Future<void> fetchRoute() async {
    emit(const MapState.loading());

    try {
      final routePoints = await _mapRepository.fetchRoute(
        start: myLocation,
        middle: packageLocation,
        end: destinationLocation,
      );

      emit(MapState.loaded(routePoints));
    } catch (e) {
      emit(MapState.error(e.toString()));
    }
  }
}
