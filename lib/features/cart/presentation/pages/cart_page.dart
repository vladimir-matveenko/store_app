import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:store_app/core/presentation/widgets/app_back_button.dart';
import 'package:store_app/core/presentation/widgets/app_loader.dart';
import 'package:store_app/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:store_app/features/cart/presentation/widgets/product_in_cart_list.dart';

import '../bloc/cart_state.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('cartScreen.screenName'.tr()),
        centerTitle: true,
        leading: const AppBackButton(),
      ),
      body: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
          return state.isLoading
              ? const AppLoader()
              : Padding(
                  padding: const .all(16.0),
                  child: Column(
                    crossAxisAlignment: .start,
                    spacing: 8.0,
                    children: [
                      Expanded(
                        child: ProductInCartList(
                          products: state.cart?.products ?? [],
                          scrollController: _scrollController,
                        ),
                      ),
                      Row(
                        spacing: 12.0,
                        mainAxisAlignment: .end,
                        children: [
                          Text(
                            '\$${state.cart?.total.toStringAsFixed(2)}',
                            style: textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              context.pop();
                            },
                            child: Text('cartScreen.buy'.tr()),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
        },
      ),
    );
  }
}
