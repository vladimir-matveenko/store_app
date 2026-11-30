import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:store_app/features/products/domain/entity/meta_entity.dart';

part 'meta_model.freezed.dart';

part 'meta_model.g.dart';

@freezed
abstract class MetaModel with _$MetaModel {
  const factory MetaModel({
    DateTime? createdAt,
    DateTime? updatedAt,
    String? barcode,
    String? qrCode,
  }) = _MetaModel;

  factory MetaModel.fromJson(Map<String, dynamic> json) =>
      _$MetaModelFromJson(json);
}

extension MetaModelExt on MetaModel {
  MetaEntity toEntity() => MetaEntity(
    createdAt: createdAt,
    updatedAt: updatedAt,
    barcode: barcode,
    qrCode: qrCode,
  );
}
