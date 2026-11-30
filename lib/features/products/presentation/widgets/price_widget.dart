import 'package:material_ui/material_ui.dart';

class PriceWidget extends StatelessWidget {
  const new({
    super.key,
    required this.price,
    this.discountPercentage,
    this.useBlackText = true,
  });

  final double price;
  final double? discountPercentage;
  final bool useBlackText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final textColor = useBlackText ? Colors.black : null;
    if (discountPercentage == null) {
      return Text('\$$price', style: textTheme.bodyLarge);
    }
    return Column(
      crossAxisAlignment: .start,
      spacing: 8.0,
      children: [
        Row(
          spacing: 8.0,
          children: [
            Text(
              '\$$price',
              style: textTheme.bodySmall?.copyWith(
                color: textColor,
                decoration: .lineThrough,
                decorationColor: textColor,
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: theme.colorScheme.error,
                borderRadius: .circular(4.0),
              ),
              padding: const .all(4.0),
              child: Text(
                '-$discountPercentage%',
                style: textTheme.bodySmall?.copyWith(color: Colors.white),
              ),
            ),
          ],
        ),
        Text(
          '\$${(price * (1 - discountPercentage! / 100)).toStringAsFixed(2)}',
          style: textTheme.titleLarge?.copyWith(
            color: textColor,
            fontWeight: .w600,
          ),
        ),
      ],
    );
  }
}
