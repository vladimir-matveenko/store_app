import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:store_app/core/network/base_remote_data_source.dart';
import 'package:store_app/features/cart/data/models/cart_model.dart';
import 'package:store_app/features/cart/data/models/product_in_cart_model.dart';

abstract class CartRemoteDataSource {
  Future<List<CartModel>?> fetchCartByUserId(
    int userId, {
    int? offset,
    int? limit,
  });

  Future<CartModel?> updateCart({
    required int cartId,
    required List<ProductInCartModel> products,
  });
}

@LazySingleton(as: CartRemoteDataSource)
class CartRemoteDataSourceImpl extends BaseRemoteDataSource
    implements CartRemoteDataSource {
  CartRemoteDataSourceImpl(this.dio);

  final Dio dio;

  @override
  Future<List<CartModel>?> fetchCartByUserId(
    int userId, {
    int? offset,
    int? limit,
  }) async {
    return makeRequest<List<CartModel>?>(() async {
      final Map<String, dynamic> data = {};
      if (offset != null && limit != null) {
        data.addAll({'skip': offset, 'limit': limit});
      }

      final response = await dio.get(
        'carts/user/$userId',
        queryParameters: data,
      );
      if (response.data != null) {
        return CartModel.fromList(response.data['carts']);
      }
      return null;
    });
  }

  @override
  Future<CartModel?> updateCart({
    required int cartId,
    required List<ProductInCartModel> products,
  }) async {
    return makeRequest<CartModel?>(() async {
      final response = await dio.put(
        'carts/$cartId',
        data: {
          'merge': true,
          'products': products.map((e) => e.toJson()).toList(),
        },
      );
      if (response.data != null) {
        return CartModel.fromJson(response.data);
      }
      return null;
    });
  }
}
