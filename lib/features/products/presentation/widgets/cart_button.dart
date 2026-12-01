import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:store_app/app/routes/pages.dart';
import 'package:store_app/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:store_app/features/cart/presentation/bloc/cart_state.dart';

class CartButton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocBuilder<CartBloc, CartState>(
      builder: (context, state) {
        return Stack(
          alignment: .topRight,
          children: [
            IconButton(
              onPressed: () {
                context.push(Pages.cart);
              },
              icon: const Icon(Icons.shopping_cart_checkout, size: 24.0),
            ),
            if (state.cart != null)
              Container(
                width: 8.0,
                height: 8.0,
                decoration: BoxDecoration(
                  shape: .circle,
                  color: theme.colorScheme.primary,
                ),
              ),
          ],
        );
      },
    );
  }
}
