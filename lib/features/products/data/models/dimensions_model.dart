import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:store_app/features/products/domain/entity/dimensions_entity.dart';

part 'dimensions_model.freezed.dart';

part 'dimensions_model.g.dart';

@freezed
abstract class DimensionsModel with _$DimensionsModel {
  const factory DimensionsModel({
    double? width,
    double? height,
    double? depth,
  }) = _DimensionsModel;

  factory DimensionsModel.fromJson(Map<String, dynamic> json) =>
      _$DimensionsModelFromJson(json);
}

extension DimensionsModelExt on DimensionsModel {
  DimensionsEntity toEntity() => DimensionsEntity(
    width: width ?? 0,
    height: height ?? 0,
    depth: depth ?? 0,
  );
}
