import 'package:material_ui/material_ui.dart';

class CustomTab extends StatelessWidget {
  const new({super.key, required this.isSelected, required this.label});

  final bool isSelected;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final selectedColor = theme.colorScheme.primary;
    final unSelectedColor = theme.unselectedWidgetColor;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const .all(12.0),
      decoration: BoxDecoration(
        borderRadius: .circular(12.0),
        color: isSelected ? selectedColor : Colors.transparent,
      ),
      child: Text(
        label,
        textAlign: .center,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: isSelected ? theme.colorScheme.onPrimary : unSelectedColor,
        ),
      ),
    );
  }
}
