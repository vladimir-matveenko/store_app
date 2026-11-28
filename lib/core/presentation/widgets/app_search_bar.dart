import 'package:material_ui/material_ui.dart';

class AppSearchBar extends StatelessWidget {
  const AppSearchBar({super.key, required this.onChanged, this.controller});

  final Function(String) onChanged;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      height: 40.0,
      child: SearchBar(
        controller: controller,
        leading: Icon(Icons.search, color: theme.textTheme.bodyMedium?.color),
        onTapOutside: (PointerDownEvent event) {
          FocusManager.instance.primaryFocus?.unfocus();
        },
        onChanged: onChanged,
      ),
    );
  }
}
