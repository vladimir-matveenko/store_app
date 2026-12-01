import 'package:material_ui/material_ui.dart';

@immutable
class AppStrings {
  const AppStrings._();

  static const String baseUrl = 'https://dummyjson.com/';

  /// filters
  static const String amountsGroupName = 'amounts';
  static const String amountMin = 'amountMin';
  static const String amountMax = 'amountMax';
  static const String mapStoreName = 'myMapStore';

  /// test users
  static const testUserName = 'emilys';
  static const testUserPassword = 'emilyspass';

  /// assets
  static const assetTranslationsPath = 'assets/translations';
  static const assetLocationsPath = 'assets/locations/locations.json';
  static const String flagUsa = 'assets/svg_icons/flag_us.svg';
  static const String flagRu = 'assets/svg_icons/flag_ru.svg';
  static const String bag = 'assets/svg_icons/bag_plus.svg';
  static const String wall = 'assets/images/wall.png';
  static const String cart = 'assets/images/cart.png';
}
