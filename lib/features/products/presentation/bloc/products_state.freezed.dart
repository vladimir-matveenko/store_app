// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'products_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductsState {

 bool get isCategoriesLoading; bool get isProductLoading;/// pagination
 bool get isShowProductLoader; bool get hasReachedMaxProducts; bool get createdSuccessful; bool get deletedSuccessful; bool get isCreating; String? get error; String? get search; List<ProductEntity> get products; ProductEntity? get product; List<CategoryEntity> get categories; String? get selectedCategory; String? get createdProductCategoryId; List<AppImageEntity>? get pickedImages; List<String>? get uploadedImages; ProductsSorting? get sorting;
/// Create a copy of ProductsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductsStateCopyWith<ProductsState> get copyWith => _$ProductsStateCopyWithImpl<ProductsState>(this as ProductsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProductsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductsState&&(identical(other.isCategoriesLoading, _this.isCategoriesLoading) || other.isCategoriesLoading == _this.isCategoriesLoading)&&(identical(other.isProductLoading, _this.isProductLoading) || other.isProductLoading == _this.isProductLoading)&&(identical(other.isShowProductLoader, _this.isShowProductLoader) || other.isShowProductLoader == _this.isShowProductLoader)&&(identical(other.hasReachedMaxProducts, _this.hasReachedMaxProducts) || other.hasReachedMaxProducts == _this.hasReachedMaxProducts)&&(identical(other.createdSuccessful, _this.createdSuccessful) || other.createdSuccessful == _this.createdSuccessful)&&(identical(other.deletedSuccessful, _this.deletedSuccessful) || other.deletedSuccessful == _this.deletedSuccessful)&&(identical(other.isCreating, _this.isCreating) || other.isCreating == _this.isCreating)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.search, _this.search) || other.search == _this.search)&&const DeepCollectionEquality().equals(other.products, _this.products)&&(identical(other.product, _this.product) || other.product == _this.product)&&const DeepCollectionEquality().equals(other.categories, _this.categories)&&(identical(other.selectedCategory, _this.selectedCategory) || other.selectedCategory == _this.selectedCategory)&&(identical(other.createdProductCategoryId, _this.createdProductCategoryId) || other.createdProductCategoryId == _this.createdProductCategoryId)&&const DeepCollectionEquality().equals(other.pickedImages, _this.pickedImages)&&const DeepCollectionEquality().equals(other.uploadedImages, _this.uploadedImages)&&(identical(other.sorting, _this.sorting) || other.sorting == _this.sorting));
}


@override
int get hashCode {
  final _this = this as ProductsState;
  return Object.hash(runtimeType,_this.isCategoriesLoading,_this.isProductLoading,_this.isShowProductLoader,_this.hasReachedMaxProducts,_this.createdSuccessful,_this.deletedSuccessful,_this.isCreating,_this.error,_this.search,const DeepCollectionEquality().hash(_this.products),_this.product,const DeepCollectionEquality().hash(_this.categories),_this.selectedCategory,_this.createdProductCategoryId,const DeepCollectionEquality().hash(_this.pickedImages),const DeepCollectionEquality().hash(_this.uploadedImages),_this.sorting);
}

@override
String toString() {
  final _this = this as ProductsState;
  return 'ProductsState(isCategoriesLoading: ${_this.isCategoriesLoading}, isProductLoading: ${_this.isProductLoading}, isShowProductLoader: ${_this.isShowProductLoader}, hasReachedMaxProducts: ${_this.hasReachedMaxProducts}, createdSuccessful: ${_this.createdSuccessful}, deletedSuccessful: ${_this.deletedSuccessful}, isCreating: ${_this.isCreating}, error: ${_this.error}, search: ${_this.search}, products: ${_this.products}, product: ${_this.product}, categories: ${_this.categories}, selectedCategory: ${_this.selectedCategory}, createdProductCategoryId: ${_this.createdProductCategoryId}, pickedImages: ${_this.pickedImages}, uploadedImages: ${_this.uploadedImages}, sorting: ${_this.sorting})';
}


}

/// @nodoc
abstract mixin class $ProductsStateCopyWith<$Res>  {
  factory $ProductsStateCopyWith(ProductsState value, $Res Function(ProductsState) _then) = _$ProductsStateCopyWithImpl;
@useResult
$Res call({
 bool isCategoriesLoading, bool isProductLoading, bool isShowProductLoader, bool hasReachedMaxProducts, bool createdSuccessful, bool deletedSuccessful, bool isCreating, String? error, String? search, List<ProductEntity> products, ProductEntity? product, List<CategoryEntity> categories, String? selectedCategory, String? createdProductCategoryId, List<AppImageEntity>? pickedImages, List<String>? uploadedImages, ProductsSorting? sorting
});




}
/// @nodoc
class _$ProductsStateCopyWithImpl<$Res>
    implements $ProductsStateCopyWith<$Res> {
  _$ProductsStateCopyWithImpl(this._self, this._then);

  final ProductsState _self;
  final $Res Function(ProductsState) _then;

/// Create a copy of ProductsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isCategoriesLoading = null,Object? isProductLoading = null,Object? isShowProductLoader = null,Object? hasReachedMaxProducts = null,Object? createdSuccessful = null,Object? deletedSuccessful = null,Object? isCreating = null,Object? error = freezed,Object? search = freezed,Object? products = null,Object? product = freezed,Object? categories = null,Object? selectedCategory = freezed,Object? createdProductCategoryId = freezed,Object? pickedImages = freezed,Object? uploadedImages = freezed,Object? sorting = freezed,}) {
  return _then(ProductsState(
isCategoriesLoading: null == isCategoriesLoading ? _self.isCategoriesLoading : isCategoriesLoading // ignore: cast_nullable_to_non_nullable
as bool,isProductLoading: null == isProductLoading ? _self.isProductLoading : isProductLoading // ignore: cast_nullable_to_non_nullable
as bool,isShowProductLoader: null == isShowProductLoader ? _self.isShowProductLoader : isShowProductLoader // ignore: cast_nullable_to_non_nullable
as bool,hasReachedMaxProducts: null == hasReachedMaxProducts ? _self.hasReachedMaxProducts : hasReachedMaxProducts // ignore: cast_nullable_to_non_nullable
as bool,createdSuccessful: null == createdSuccessful ? _self.createdSuccessful : createdSuccessful // ignore: cast_nullable_to_non_nullable
as bool,deletedSuccessful: null == deletedSuccessful ? _self.deletedSuccessful : deletedSuccessful // ignore: cast_nullable_to_non_nullable
as bool,isCreating: null == isCreating ? _self.isCreating : isCreating // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as List<ProductEntity>,product: freezed == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as ProductEntity?,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryEntity>,selectedCategory: freezed == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as String?,createdProductCategoryId: freezed == createdProductCategoryId ? _self.createdProductCategoryId : createdProductCategoryId // ignore: cast_nullable_to_non_nullable
as String?,pickedImages: freezed == pickedImages ? _self.pickedImages : pickedImages // ignore: cast_nullable_to_non_nullable
as List<AppImageEntity>?,uploadedImages: freezed == uploadedImages ? _self.uploadedImages : uploadedImages // ignore: cast_nullable_to_non_nullable
as List<String>?,sorting: freezed == sorting ? _self.sorting : sorting // ignore: cast_nullable_to_non_nullable
as ProductsSorting?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductsState].
extension ProductsStatePatterns on ProductsState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductsState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductsState value)  $default,){
final _that = this;
switch (_that) {
case _ProductsState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductsState value)?  $default,){
final _that = this;
switch (_that) {
case _ProductsState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isCategoriesLoading,  bool isProductLoading,  bool isShowProductLoader,  bool hasReachedMaxProducts,  bool createdSuccessful,  bool deletedSuccessful,  bool isCreating,  String? error,  String? search,  List<ProductEntity> products,  ProductEntity? product,  List<CategoryEntity> categories,  String? selectedCategory,  String? createdProductCategoryId,  List<AppImageEntity>? pickedImages,  List<String>? uploadedImages,  ProductsSorting? sorting)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductsState() when $default != null:
return $default(_that.isCategoriesLoading,_that.isProductLoading,_that.isShowProductLoader,_that.hasReachedMaxProducts,_that.createdSuccessful,_that.deletedSuccessful,_that.isCreating,_that.error,_that.search,_that.products,_that.product,_that.categories,_that.selectedCategory,_that.createdProductCategoryId,_that.pickedImages,_that.uploadedImages,_that.sorting);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isCategoriesLoading,  bool isProductLoading,  bool isShowProductLoader,  bool hasReachedMaxProducts,  bool createdSuccessful,  bool deletedSuccessful,  bool isCreating,  String? error,  String? search,  List<ProductEntity> products,  ProductEntity? product,  List<CategoryEntity> categories,  String? selectedCategory,  String? createdProductCategoryId,  List<AppImageEntity>? pickedImages,  List<String>? uploadedImages,  ProductsSorting? sorting)  $default,) {final _that = this;
switch (_that) {
case _ProductsState():
return $default(_that.isCategoriesLoading,_that.isProductLoading,_that.isShowProductLoader,_that.hasReachedMaxProducts,_that.createdSuccessful,_that.deletedSuccessful,_that.isCreating,_that.error,_that.search,_that.products,_that.product,_that.categories,_that.selectedCategory,_that.createdProductCategoryId,_that.pickedImages,_that.uploadedImages,_that.sorting);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isCategoriesLoading,  bool isProductLoading,  bool isShowProductLoader,  bool hasReachedMaxProducts,  bool createdSuccessful,  bool deletedSuccessful,  bool isCreating,  String? error,  String? search,  List<ProductEntity> products,  ProductEntity? product,  List<CategoryEntity> categories,  String? selectedCategory,  String? createdProductCategoryId,  List<AppImageEntity>? pickedImages,  List<String>? uploadedImages,  ProductsSorting? sorting)?  $default,) {final _that = this;
switch (_that) {
case _ProductsState() when $default != null:
return $default(_that.isCategoriesLoading,_that.isProductLoading,_that.isShowProductLoader,_that.hasReachedMaxProducts,_that.createdSuccessful,_that.deletedSuccessful,_that.isCreating,_that.error,_that.search,_that.products,_that.product,_that.categories,_that.selectedCategory,_that.createdProductCategoryId,_that.pickedImages,_that.uploadedImages,_that.sorting);case _:
  return null;

}
}

}

/// @nodoc


class _ProductsState implements ProductsState {
  const _ProductsState({this.isCategoriesLoading = false, this.isProductLoading = false, this.isShowProductLoader = false, this.hasReachedMaxProducts = false, this.createdSuccessful = false, this.deletedSuccessful = false, this.isCreating = false, this.error, this.search,  List<ProductEntity> products = const [], this.product,  List<CategoryEntity> categories = const [], this.selectedCategory, this.createdProductCategoryId,  List<AppImageEntity>? pickedImages,  List<String>? uploadedImages, this.sorting}): _products = products,_categories = categories,_pickedImages = pickedImages,_uploadedImages = uploadedImages;
  

@override@JsonKey() final  bool isCategoriesLoading;
@override@JsonKey() final  bool isProductLoading;
/// pagination
@override@JsonKey() final  bool isShowProductLoader;
@override@JsonKey() final  bool hasReachedMaxProducts;
@override@JsonKey() final  bool createdSuccessful;
@override@JsonKey() final  bool deletedSuccessful;
@override@JsonKey() final  bool isCreating;
@override final  String? error;
@override final  String? search;
 final  List<ProductEntity> _products;
@override@JsonKey() List<ProductEntity> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}

@override final  ProductEntity? product;
 final  List<CategoryEntity> _categories;
@override@JsonKey() List<CategoryEntity> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

@override final  String? selectedCategory;
@override final  String? createdProductCategoryId;
 final  List<AppImageEntity>? _pickedImages;
@override List<AppImageEntity>? get pickedImages {
  final value = _pickedImages;
  if (value == null) return null;
  if (_pickedImages is EqualUnmodifiableListView) return _pickedImages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _uploadedImages;
@override List<String>? get uploadedImages {
  final value = _uploadedImages;
  if (value == null) return null;
  if (_uploadedImages is EqualUnmodifiableListView) return _uploadedImages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  ProductsSorting? sorting;

/// Create a copy of ProductsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductsStateCopyWith<_ProductsState> get copyWith => __$ProductsStateCopyWithImpl<_ProductsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductsState&&(identical(other.isCategoriesLoading, isCategoriesLoading) || other.isCategoriesLoading == isCategoriesLoading)&&(identical(other.isProductLoading, isProductLoading) || other.isProductLoading == isProductLoading)&&(identical(other.isShowProductLoader, isShowProductLoader) || other.isShowProductLoader == isShowProductLoader)&&(identical(other.hasReachedMaxProducts, hasReachedMaxProducts) || other.hasReachedMaxProducts == hasReachedMaxProducts)&&(identical(other.createdSuccessful, createdSuccessful) || other.createdSuccessful == createdSuccessful)&&(identical(other.deletedSuccessful, deletedSuccessful) || other.deletedSuccessful == deletedSuccessful)&&(identical(other.isCreating, isCreating) || other.isCreating == isCreating)&&(identical(other.error, error) || other.error == error)&&(identical(other.search, search) || other.search == search)&&const DeepCollectionEquality().equals(other.products, _products)&&(identical(other.product, product) || other.product == product)&&const DeepCollectionEquality().equals(other.categories, _categories)&&(identical(other.selectedCategory, selectedCategory) || other.selectedCategory == selectedCategory)&&(identical(other.createdProductCategoryId, createdProductCategoryId) || other.createdProductCategoryId == createdProductCategoryId)&&const DeepCollectionEquality().equals(other.pickedImages, _pickedImages)&&const DeepCollectionEquality().equals(other.uploadedImages, _uploadedImages)&&(identical(other.sorting, sorting) || other.sorting == sorting));
}


@override
int get hashCode {
    return Object.hash(runtimeType,isCategoriesLoading,isProductLoading,isShowProductLoader,hasReachedMaxProducts,createdSuccessful,deletedSuccessful,isCreating,error,search,const DeepCollectionEquality().hash(_products),product,const DeepCollectionEquality().hash(_categories),selectedCategory,createdProductCategoryId,const DeepCollectionEquality().hash(_pickedImages),const DeepCollectionEquality().hash(_uploadedImages),sorting);
}

@override
String toString() {
    return 'ProductsState(isCategoriesLoading: $isCategoriesLoading, isProductLoading: $isProductLoading, isShowProductLoader: $isShowProductLoader, hasReachedMaxProducts: $hasReachedMaxProducts, createdSuccessful: $createdSuccessful, deletedSuccessful: $deletedSuccessful, isCreating: $isCreating, error: $error, search: $search, products: $products, product: $product, categories: $categories, selectedCategory: $selectedCategory, createdProductCategoryId: $createdProductCategoryId, pickedImages: $pickedImages, uploadedImages: $uploadedImages, sorting: $sorting)';
}


}

/// @nodoc
abstract mixin class _$ProductsStateCopyWith<$Res> implements $ProductsStateCopyWith<$Res> {
  factory _$ProductsStateCopyWith(_ProductsState value, $Res Function(_ProductsState) _then) = __$ProductsStateCopyWithImpl;
@override @useResult
$Res call({
 bool isCategoriesLoading, bool isProductLoading, bool isShowProductLoader, bool hasReachedMaxProducts, bool createdSuccessful, bool deletedSuccessful, bool isCreating, String? error, String? search, List<ProductEntity> products, ProductEntity? product, List<CategoryEntity> categories, String? selectedCategory, String? createdProductCategoryId, List<AppImageEntity>? pickedImages, List<String>? uploadedImages, ProductsSorting? sorting
});




}
/// @nodoc
class __$ProductsStateCopyWithImpl<$Res>
    implements _$ProductsStateCopyWith<$Res> {
  __$ProductsStateCopyWithImpl(this._self, this._then);

  final _ProductsState _self;
  final $Res Function(_ProductsState) _then;

/// Create a copy of ProductsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isCategoriesLoading = null,Object? isProductLoading = null,Object? isShowProductLoader = null,Object? hasReachedMaxProducts = null,Object? createdSuccessful = null,Object? deletedSuccessful = null,Object? isCreating = null,Object? error = freezed,Object? search = freezed,Object? products = null,Object? product = freezed,Object? categories = null,Object? selectedCategory = freezed,Object? createdProductCategoryId = freezed,Object? pickedImages = freezed,Object? uploadedImages = freezed,Object? sorting = freezed,}) {
  return _then(_ProductsState(
isCategoriesLoading: null == isCategoriesLoading ? _self.isCategoriesLoading : isCategoriesLoading // ignore: cast_nullable_to_non_nullable
as bool,isProductLoading: null == isProductLoading ? _self.isProductLoading : isProductLoading // ignore: cast_nullable_to_non_nullable
as bool,isShowProductLoader: null == isShowProductLoader ? _self.isShowProductLoader : isShowProductLoader // ignore: cast_nullable_to_non_nullable
as bool,hasReachedMaxProducts: null == hasReachedMaxProducts ? _self.hasReachedMaxProducts : hasReachedMaxProducts // ignore: cast_nullable_to_non_nullable
as bool,createdSuccessful: null == createdSuccessful ? _self.createdSuccessful : createdSuccessful // ignore: cast_nullable_to_non_nullable
as bool,deletedSuccessful: null == deletedSuccessful ? _self.deletedSuccessful : deletedSuccessful // ignore: cast_nullable_to_non_nullable
as bool,isCreating: null == isCreating ? _self.isCreating : isCreating // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<ProductEntity>,product: freezed == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as ProductEntity?,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryEntity>,selectedCategory: freezed == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as String?,createdProductCategoryId: freezed == createdProductCategoryId ? _self.createdProductCategoryId : createdProductCategoryId // ignore: cast_nullable_to_non_nullable
as String?,pickedImages: freezed == pickedImages ? _self._pickedImages : pickedImages // ignore: cast_nullable_to_non_nullable
as List<AppImageEntity>?,uploadedImages: freezed == uploadedImages ? _self._uploadedImages : uploadedImages // ignore: cast_nullable_to_non_nullable
as List<String>?,sorting: freezed == sorting ? _self.sorting : sorting // ignore: cast_nullable_to_non_nullable
as ProductsSorting?,
  ));
}


}

// dart format on
