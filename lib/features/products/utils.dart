import 'package:material_ui/material_ui.dart';
import 'package:store_app/core/presentation/theme/app_semantic_colors.dart';
import 'package:store_app/features/products/domain/entity/category_entity.dart';

@immutable
class ProductsUtils {
  const ProductsUtils._();

  static bool isBottom(ScrollController scrollController) {
    if (!scrollController.hasClients) return false;
    final maxScroll = scrollController.position.maxScrollExtent;
    final currentScroll = scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  static List<CategoryEntity> filterCategoriesBySearchTerm(
    List<CategoryEntity> categories,
    String? searchTerm,
  ) {
    if (searchTerm == null || searchTerm.isEmpty) {
      return categories;
    }
    final term = searchTerm.toLowerCase();
    return categories
        .where((category) => category.name.toLowerCase().contains(term))
        .toList();
  }

  static Color getAvailabilityColor(
    BuildContext context, {
    required String availability,
  }) {
    if (availability.trim().toLowerCase() == 'in stock') {
      return Theme.of(context).extension<AppSemanticColors>()!.success;
    }
    return Colors.yellow;
  }
}
