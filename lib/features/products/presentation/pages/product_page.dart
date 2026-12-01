import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:store_app/core/presentation/widgets/custom_tab_bar.dart';
import 'package:store_app/features/products/presentation/bloc/products_bloc.dart';
import 'package:store_app/features/products/presentation/bloc/products_event.dart';
import 'package:store_app/features/products/presentation/widgets/about_product.dart';
import 'package:store_app/features/products/presentation/widgets/reviews_list.dart';

class ProductPage extends StatefulWidget {
  const ProductPage({super.key, required this.id});

  final String id;

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int? initialIndex;
  int _currentIndex = 0;
  final int tabCount = 2;

  /// Initialized tabs
  final Map<int, Widget> _builtTabs = {};

  Widget _buildTab(int index) {
    /// return if already exist
    if (_builtTabs.containsKey(index)) {
      return _builtTabs[index]!;
    }

    late final Widget tab;
    switch (index) {
      case 0:
        tab = const AboutProduct();
        break;
      case 1:
        tab = const ReviewsList();
        break;
      default:
        tab = const SizedBox();
    }

    _builtTabs[index] = tab;
    return tab;
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      initialIndex: initialIndex ?? 0,
      length: tabCount,
      vsync: this,
    );
    _currentIndex = _tabController.index;
    _tabController.addListener(() {
      if (_tabController.index != _currentIndex) {
        _currentIndex = _tabController.index;
        setState(() {});
      }
    });
    context.read<ProductsBloc>().add(ProductFetched(widget.id));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Builder(
          key: ValueKey(context.locale),
          builder: (context) {
            return Padding(
              padding: const .symmetric(horizontal: 8.0),
              child: CustomTabBar(
                tabs: [
                  'productScreen.tabs.aboutProduct'.tr(),
                  'productScreen.tabs.reviews'.tr(),
                ],
                selectedIndex: _tabController.index,
                useDifferentBorderForOuter: true,
                onTap: (i) => _tabController.animateTo(i),
                barDecoration: const BoxDecoration(color: Colors.transparent),
                barPadding: const .symmetric(vertical: 8.0),
                buttonBorderRadius: 12.0,
                buttonColor: theme.unselectedWidgetColor,
                labelColor: theme.disabledColor,
                selectedButtonColor: theme.colorScheme.primary,
                selectedLabelColor: Colors.white,
                separator: const SizedBox(),
                fontSize: 14.0,
              ),
            );
          },
        ),
        Expanded(
          child: IndexedStack(
            index: _tabController.index,
            children: List.generate(tabCount, _buildTab),
          ),
        ),
      ],
    );
  }
}
