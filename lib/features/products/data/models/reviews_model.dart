import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:store_app/features/products/domain/entity/image_entity.dart';
import 'package:store_app/features/products/domain/entity/reviews_entity.dart';

part 'reviews_model.freezed.dart';

part 'reviews_model.g.dart';

@freezed
abstract class ReviewsModel with _$ReviewsModel {
  const factory ReviewsModel({
    int? rating,
    String? comment,
    String? date,
    String? reviewerName,
    String? reviewerEmail,
  }) = _ReviewsModel;

  factory ReviewsModel.fromJson(Map<String, dynamic> json) =>
      _$ReviewsModelFromJson(json);
}

extension ReviewsModelExt on ReviewsModel {
  ReviewsEntity toEntity() =>
      ReviewsEntity(
        rating: rating,
        comment: comment,
        date: date,
        reviewerName: reviewerName,
        reviewerEmail: reviewerEmail,
      );
}
