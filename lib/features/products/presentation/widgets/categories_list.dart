import 'package:material_ui/material_ui.dart';
import 'package:store_app/core/presentation/widgets/no_items_widget.dart';
import 'package:store_app/features/products/domain/entity/category_entity.dart';

class CategoriesList extends StatelessWidget {
  const CategoriesList({
    super.key,
    required this.categories,
    this.selectedCategory,
    required this.onTap,
  });

  final List<CategoryEntity> categories;
  final String? selectedCategory;
  final Function(CategoryEntity) onTap;

  @override
  Widget build(BuildContext context) {
    if (categories.isEmpty) {
      return const NoItemsWidget();
    }
    final items = categories.map((category) {
      final isSelected = selectedCategory == category.slug;
      return ListItem(
        key: ValueKey(category.slug),
        isSelected: isSelected,
        onTap: () {
          onTap(category);
        },
        category: category,
      );
    }).toList();
    return Wrap(spacing: 8.0, runSpacing: 8.0, children: items);
  }
}

class ListItem extends StatelessWidget {
  const ListItem({
    super.key,
    required this.category,
    this.isSelected = false,
    required this.onTap,
  });

  final CategoryEntity category;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          borderRadius: .circular(8.0),
          color: isSelected ? theme.unselectedWidgetColor : theme.cardColor,
        ),
        child: Column(
          spacing: 8.0,
          mainAxisAlignment: .start,
          crossAxisAlignment: .start,
          children: [
            Text(
              category.name,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: isSelected ? theme.colorScheme.primary : null,
              ),
              softWrap: true,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }
}
