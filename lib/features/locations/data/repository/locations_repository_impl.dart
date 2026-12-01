import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:store_app/core/error/failure.dart';
import 'package:store_app/core/error/mapper.dart';
import 'package:store_app/features/locations/data/data_sources/locations_local_data_source.dart';
import 'package:store_app/features/locations/domain/entity/location_entity.dart';
import 'package:store_app/features/locations/domain/repository/locations_repository.dart';

import '../models/location_model.dart';

@LazySingleton(as: LocationsRepository)
class LocationsRepositoryImpl implements LocationsRepository {
  LocationsRepositoryImpl(this._dataSource);

  final LocationsLocalDataSource _dataSource;

  @override
  Future<Either<Failure, List<LocationEntity>>> fetchLocations(
    String jsonPath,
  ) async {
    try {
      final locations = await _dataSource.fetchLocations(jsonPath);
      final list = locations?.map((e) => e.toEntity()).toList() ?? [];
      return Right(list);
    } catch (e) {
      return Left(mapExceptionToFailure(e));
    }
  }
}
