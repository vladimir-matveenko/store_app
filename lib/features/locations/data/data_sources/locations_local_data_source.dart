import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:store_app/app/utils/utils.dart';
import 'package:store_app/features/locations/data/models/location_model.dart';

abstract class LocationsLocalDataSource {
  Future<List<LocationModel>?> fetchLocations(String jsonPath);
}

@LazySingleton(as: LocationsLocalDataSource)
class LocationsLocalDataSourceImpl implements LocationsLocalDataSource {
  LocationsLocalDataSourceImpl(this.dio);

  final Dio dio;

  @override
  Future<List<LocationModel>?> fetchLocations(String jsonPath) async {
    final data = await AppUtils.loadJsonFromAssets(jsonPath);
    return LocationModel.fromList(data);
  }
}
