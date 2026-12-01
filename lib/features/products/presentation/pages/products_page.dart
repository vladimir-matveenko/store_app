import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:store_app/core/presentation/widgets/app_loader.dart';
import 'package:store_app/core/presentation/widgets/app_message.dart';
import 'package:store_app/core/presentation/widgets/no_items_widget.dart';
import 'package:store_app/core/presentation/widgets/scroll_up_wrapper.dart';
import 'package:store_app/features/products/presentation/bloc/products_bloc.dart';
import 'package:store_app/features/products/presentation/bloc/products_state.dart';
import 'package:store_app/features/products/presentation/widgets/cart_button.dart';
import 'package:store_app/features/products/presentation/widgets/categories_list.dart';
import 'package:store_app/features/products/presentation/widgets/products_list.dart';
import 'package:store_app/features/products/presentation/widgets/sorting_selector.dart';
import 'package:store_app/features/products/utils.dart';

import '../../../../core/presentation/widgets/app_search_bar.dart';
import '../bloc/products_event.dart';

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  late ProductsBloc productsBloc;
  final _scrollController = ScrollController();
  final _searchController = TextEditingController();

  void _onScroll() {
    if (ProductsUtils.isBottom(_scrollController)) {
      productsBloc.add(const NextProductsFetched());
    }
  }

  @override
  void initState() {
    super.initState();
    productsBloc = context.read<ProductsBloc>();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProductsBloc, ProductsState>(
      listenWhen: (previous, current) {
        if (previous.deletedSuccessful != current.deletedSuccessful &&
            current.deletedSuccessful) {
          return true;
        }
        return false;
      },
      listener: (context, state) {
        AppMessage.success(
          context,
          message: 'productsScreen.deletedSuccessful'.tr(),
          onClose: () {
            productsBloc.add(const DataRemoved());
          },
        );
      },
      builder: (context, state) {
        final isLoading = state.isCategoriesLoading || state.isProductsLoading;
        if (state.search == null && _searchController.text.isNotEmpty) {
          _searchController.clear();
        }

        return isLoading
            ? const AppLoader()
            : ScrollUpWrapper(
                controller: _scrollController,
                child: Padding(
                  padding: const .only(left: 16.0),
                  child: CustomScrollView(
                    controller: _scrollController,
                    physics: const ClampingScrollPhysics(),
                    slivers: [
                      SliverPadding(
                        padding: const .only(top: 12.0, right: 16.0),
                        sliver: SliverToBoxAdapter(
                          child: Row(
                            spacing: 8.0,
                            children: [
                              Expanded(
                                child: AppSearchBar(
                                  controller: _searchController,
                                  onChanged: (search) {
                                    productsBloc.add(
                                      ProductsSearchStarted(search: search),
                                    );
                                  },
                                ),
                              ),
                              const CartButton(),
                            ],
                          ),
                        ),
                      ),
                      SliverPadding(
                        padding: const .only(top: 12.0),
                        sliver: SliverToBoxAdapter(
                          child: CategoriesList(
                            categories: state.categories,
                            selectedCategory: state.selectedCategory,
                            onTap: (category) {
                              final isSelected =
                                  category.slug == state.selectedCategory;
                              productsBloc.add(
                                ProductsCategorySelected(
                                  categoryId: isSelected ? '' : category.slug,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      SliverPadding(
                        padding: const .only(top: 12.0),
                        sliver: SliverToBoxAdapter(
                          child: Builder(
                            key: ValueKey(context.locale),
                            builder: (context) {
                              return SortingSelector(
                                onChanged: (value) {
                                  productsBloc.add(
                                    ProductsSortingChanged(sorting: value),
                                  );
                                },
                                initialValue: state.sorting,
                              );
                            },
                          ),
                        ),
                      ),
                      SliverPadding(
                        padding: const .only(top: 24.0, right: 16.0),
                        sliver: ProductsList(products: state.products),
                      ),
                      // Show empty state when there are no products and not loading
                      if (state.products.isEmpty && !isLoading)
                        const SliverFillRemaining(
                          hasScrollBody: false,
                          child: NoItemsWidget(),
                        ),
                      if (state.isShowProductLoader)
                        const SliverPadding(
                          padding: .symmetric(vertical: 24.0),
                          sliver: SliverToBoxAdapter(
                            child: Center(
                              child: SizedBox(
                                width: 40.0,
                                height: 40.0,
                                child: CircularProgressIndicator.adaptive(
                                  strokeWidth: 2.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              );
      },
    );
  }
}
