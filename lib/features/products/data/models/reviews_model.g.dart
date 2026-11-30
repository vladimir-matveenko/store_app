// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reviews_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReviewsModel _$ReviewsModelFromJson(Map<String, dynamic> json) =>
    _ReviewsModel(
      rating: (json['rating'] as num?)?.toInt(),
      comment: json['comment'] as String?,
      date: json['date'] as String?,
      reviewerName: json['reviewerName'] as String?,
      reviewerEmail: json['reviewerEmail'] as String?,
    );

Map<String, dynamic> _$ReviewsModelToJson(_ReviewsModel instance) =>
    <String, dynamic>{
      'rating': ?instance.rating,
      'comment': ?instance.comment,
      'date': ?instance.date,
      'reviewerName': ?instance.reviewerName,
      'reviewerEmail': ?instance.reviewerEmail,
    };
