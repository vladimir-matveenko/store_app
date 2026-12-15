import 'package:material_ui/material_ui.dart';

class ImageCounter extends StatelessWidget {
  const new({super.key, required this.current, required this.total});

  final int current;
  final int total;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    return Container(
      margin: const .only(bottom: 4.0),
      padding: const .symmetric(vertical: 4.0, horizontal: 8.0),
      decoration: BoxDecoration(
        borderRadius: .circular(8.0),
        color: Colors.cyan.withValues(alpha: 0.2),
      ),
      child: Text(
        '${current + 1} / $total',
        style: textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onPrimary,
        ),
      ),
    );
  }
}
