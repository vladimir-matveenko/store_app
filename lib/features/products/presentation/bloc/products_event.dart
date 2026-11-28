import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:store_app/app/constants/app_enums.dart';

import '../../domain/entity/app_image_entity.dart';

part 'products_event.freezed.dart';

@freezed
class ProductsEvent with _$ProductsEvent {
  const factory ProductsEvent.dataInitialized() = DataInitialized;

  const factory ProductsEvent.productsFetched({
    @Default(true) bool loadSilent,
  }) = ProductsFetched;

  const factory ProductsEvent.nextProductsFetched() = NextProductsFetched;

  const factory ProductsEvent.productsSearchStarted({String? search}) =
      ProductsSearchStarted;

  const factory ProductsEvent.productsSortingChanged({
    ProductsSorting? sorting,
  }) = ProductsSortingChanged;

  const factory ProductsEvent.productsCategorySelected({String? categoryId}) =
      ProductsCategorySelected;

  const factory ProductsEvent.categoriesFetched({
    @Default(true) bool loadSilent,
  }) = CategoriesFetched;

  const factory ProductsEvent.productFetched(String id) = ProductFetched;

  const factory ProductsEvent.createdProductCategorySelected({
    required String categoryId,
  }) = CreatedProductCategorySelected;

  const factory ProductsEvent.productCreated({
    required String title,
    required String description,
    required double price,
  }) = ProductCreated;

  const factory ProductsEvent.productDeleted({required int id}) =
      ProductDeleted;

  const factory ProductsEvent.imagePicked({Uint8List? bytes}) = ImagePicked;

  const factory ProductsEvent.imageRemoved({required AppImageEntity image}) =
      ImageRemoved;

  const factory ProductsEvent.dataRemoved() = DataRemoved;
}
