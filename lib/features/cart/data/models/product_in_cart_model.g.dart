// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_in_cart_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductInCartModel _$ProductInCartModelFromJson(Map<String, dynamic> json) =>
    _ProductInCartModel(
      id: (json['id'] as num?)?.toInt(),
      title: json['title'] as String?,
      price: (json['price'] as num?)?.toDouble(),
      quantity: (json['quantity'] as num?)?.toInt(),
      total: (json['total'] as num?)?.toDouble(),
      discountPercentage: (json['discountPercentage'] as num?)?.toDouble(),
      discountedTotal: (json['discountedTotal'] as num?)?.toDouble(),
      thumbnail: json['thumbnail'] as String?,
    );

Map<String, dynamic> _$ProductInCartModelToJson(_ProductInCartModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'title': ?instance.title,
      'price': ?instance.price,
      'quantity': ?instance.quantity,
      'total': ?instance.total,
      'discountPercentage': ?instance.discountPercentage,
      'discountedTotal': ?instance.discountedTotal,
      'thumbnail': ?instance.thumbnail,
    };
