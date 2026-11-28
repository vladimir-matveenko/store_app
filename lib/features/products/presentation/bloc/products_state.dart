import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:store_app/app/constants/app_enums.dart';
import 'package:store_app/features/products/domain/entity/app_image_entity.dart';
import 'package:store_app/features/products/domain/entity/category_entity.dart';
import 'package:store_app/features/products/domain/entity/product_entity.dart';

part 'products_state.freezed.dart';

@freezed
abstract class ProductsState with _$ProductsState {
  const factory ProductsState({
    @Default(false) bool isCategoriesLoading,
    @Default(false) bool isProductLoading,

    /// pagination
    @Default(false) bool isShowProductLoader,
    @Default(false) bool hasReachedMaxProducts,

    @Default(false) bool createdSuccessful,
    @Default(false) bool deletedSuccessful,
    @Default(false) bool isCreating,
    String? error,
    String? search,
    @Default([]) List<ProductEntity> products,
    ProductEntity? product,
    @Default([]) List<CategoryEntity> categories,
    String? selectedCategory,
    String? createdProductCategoryId,
    List<AppImageEntity>? pickedImages,
    List<String>? uploadedImages,
    ProductsSorting? sorting,
  }) = _ProductsState;
}
