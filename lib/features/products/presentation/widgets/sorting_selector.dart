import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:store_app/app/constants/app_enums.dart';

import '../../../../core/presentation/widgets/custom_dropdown_menu.dart';

class SortingSelector extends StatefulWidget {
  const SortingSelector({
    super.key,
    required this.onChanged,
    this.initialValue,
    this.labels,
  });

  final Sorting? initialValue;
  final Function(Sorting) onChanged;
  final List<String>? labels;

  @override
  State<SortingSelector> createState() => _SortingSelectorState();
}

class _SortingSelectorState extends State<SortingSelector> {
  late Sorting dropdownValue;
  late Sorting initialValue;
  late TextTheme textTheme;
  List<String> customLabels = [];

  @override
  void initState() {
    super.initState();
    customLabels =
        widget.labels ??
        [
          'productsScreen.sorting.default'.tr(),
          'productsScreen.sorting.ascending'.tr(),
          'productsScreen.sorting.descending'.tr(),
        ];
    initialValue = widget.initialValue ?? Sorting.standard;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    dropdownValue = initialValue;
    textTheme = Theme.of(context).textTheme;
  }

  @override
  Widget build(BuildContext context) {
    return CustomDropdownMenu<Sorting>(
      initialValue: initialValue,
      onChanged: (value) {
        if (value != null) {
          setState(() {
            dropdownValue = value;
            widget.onChanged(value);
          });
        }
      },
      entries: Sorting.values.map((sorting) {
        final label = switch (sorting) {
          Sorting.standard => customLabels[0],
          Sorting.ascending => customLabels[1],
          Sorting.descending => customLabels[2],
        };

        return DropdownMenuEntry<Sorting>(
          value: sorting,
          label: label,
          labelWidget: Text(label, style: textTheme.bodyMedium),
        );
      }).toList(),
    );
  }
}
