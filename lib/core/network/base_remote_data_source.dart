import 'package:material_ui/material_ui.dart';

import '../error/api_error_handler.dart';

abstract class BaseRemoteDataSource {
  /// Is available only for Data Source children.
  @protected
  Future<T> makeRequest<T>(Future<T> Function() request) async {
    try {
      return await request();
    } catch (e) {
      throw ApiErrorHandler.onError(e);
    }
  }
}
