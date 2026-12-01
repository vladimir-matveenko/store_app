import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:store_app/core/presentation/widgets/app_loader.dart';
import 'package:store_app/core/presentation/widgets/scroll_up_wrapper.dart';
import 'package:store_app/features/products/domain/entity/reviews_entity.dart';
import 'package:store_app/features/products/presentation/bloc/products_bloc.dart';
import 'package:store_app/features/products/presentation/bloc/products_state.dart';
import 'package:store_app/features/products/presentation/widgets/product_rating_widget.dart';

class ReviewsList extends StatefulWidget {
  const new({super.key});

  @override
  State<ReviewsList> createState() => _ReviewsListState();
}

class _ReviewsListState extends State<ReviewsList> {
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    return BlocBuilder<ProductsBloc, ProductsState>(
      builder: (context, state) {
        return state.isProductLoading
            ? const AppLoader()
            : state.product?.reviews?.isNotEmpty == true
            ? Padding(
                padding: const .symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    Column(
                      spacing: 4.0,
                      crossAxisAlignment: .start,
                      children: [
                        ProductRatingWidget(
                          rating: state.product?.rating,
                          useBlackText: false,
                        ),
                        Text(
                          'productScreen.reviews'.plural(
                            (state.product?.reviews?.length ?? 0),
                          ),
                          style: textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    ScrollUpWrapper(
                      controller: _scrollController,
                      child: ListView.separated(
                        controller: _scrollController,
                        itemCount: state.product!.reviews!.length,
                        physics: const ClampingScrollPhysics(),
                        padding: const .symmetric(vertical: 16.0),
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          final review = state.product!.reviews![index];
                          return ListItem(
                            key: ValueKey(review.date),
                            review: review,
                          );
                        },
                        separatorBuilder: (context, index) => Divider(
                          height: 16.0,
                          thickness: 1.0,
                          color: theme.unselectedWidgetColor,
                        ),
                      ),
                    ),
                  ],
                ),
              )
            : const SizedBox();
      },
    );
  }
}

class ListItem extends StatelessWidget {
  const ListItem({super.key, required this.review});

  final ReviewsEntity review;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      spacing: 16.0,
      crossAxisAlignment: .start,
      children: [
        Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Row(
              spacing: 16.0,
              children: [
                Text(review.reviewerName ?? '', style: textTheme.bodyMedium),
                ProductRatingWidget(
                  rating: review.rating?.toDouble(),
                  useBlackText: false,
                ),
              ],
            ),
            Text(
              DateFormat(
                'yyyy.MM.dd | H:mm',
                context.locale.languageCode,
              ).format(review.date!),
              style: textTheme.bodyMedium,
            ),
          ],
        ),
        Text(review.comment ?? '', style: textTheme.bodyMedium),
      ],
    );
  }
}
