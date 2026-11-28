import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:store_app/app/constants/app_enums.dart';

import '../../../../core/presentation/widgets/custom_dropdown_menu.dart';

class SortingSelector extends StatefulWidget {
  const SortingSelector({
    super.key,
    required this.onChanged,
    this.initialValue,
  });

  final ProductsSorting? initialValue;
  final Function(ProductsSorting) onChanged;

  @override
  State<SortingSelector> createState() => _SortingSelectorState();
}

class _SortingSelectorState extends State<SortingSelector> {
  late ProductsSorting dropdownValue;
  late ProductsSorting initialValue;
  late TextTheme textTheme;

  @override
  void initState() {
    super.initState();
    initialValue = widget.initialValue ?? ProductsSorting.standard;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    dropdownValue = initialValue;
    textTheme = Theme.of(context).textTheme;
  }

  @override
  Widget build(BuildContext context) {
    return CustomDropdownMenu<ProductsSorting>(
      key: ValueKey(context.locale),
      initialValue: initialValue,
      onChanged: (value) {
        if (value != null) {
          setState(() {
            dropdownValue = value;
            widget.onChanged(value);
          });
        }
      },
      entries: <DropdownMenuEntry<ProductsSorting>>[
        DropdownMenuEntry<ProductsSorting>(
          value: ProductsSorting.standard,
          label: 'productsScreen.sorting.default'.tr(),
          labelWidget: Text(
            'productsScreen.sorting.default'.tr(),
            style: textTheme.bodyMedium,
          ),
        ),
        DropdownMenuEntry<ProductsSorting>(
          value: ProductsSorting.ascending,
          label: 'productsScreen.sorting.ascending'.tr(),
          labelWidget: Text(
            'productsScreen.sorting.ascending'.tr(),
            style: textTheme.bodyMedium,
          ),
        ),
        DropdownMenuEntry<ProductsSorting>(
          value: ProductsSorting.descending,
          label: 'productsScreen.sorting.descending'.tr(),
          labelWidget: Text(
            'productsScreen.sorting.descending'.tr(),
            style: textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}
