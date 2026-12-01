import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:store_app/core/presentation/widgets/app_loader.dart';
import 'package:store_app/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:store_app/features/cart/presentation/bloc/cart_event.dart';
import 'package:store_app/features/cart/presentation/bloc/cart_state.dart';
import 'package:store_app/features/products/domain/entity/product_entity.dart';
import 'package:store_app/features/products/presentation/bloc/products_bloc.dart';
import 'package:store_app/features/products/presentation/bloc/products_event.dart';
import 'package:store_app/features/products/presentation/bloc/products_state.dart';
import 'package:store_app/features/products/presentation/pages/product_page.dart';
import 'package:store_app/features/products/presentation/widgets/about_product.dart';

class FakeProductsEvent extends Fake implements ProductsEvent {}

class FakeCartEvent extends Fake implements CartEvent {}

class MockProductsBloc extends Mock implements ProductsBloc {}

class MockCartBloc extends Mock implements CartBloc {}

void main() async {
  TestWidgetsFlutterBinding.ensureInitialized();

  SharedPreferences.setMockInitialValues({});
  await EasyLocalization.ensureInitialized();

  setUpAll(() async {
    registerFallbackValue(FakeProductsEvent());
    registerFallbackValue(FakeCartEvent());

    await initializeDateFormatting('en', null);
  });

  late MockProductsBloc mockProductsBloc;
  late MockCartBloc mockCartBloc;

  setUp(() {
    mockProductsBloc = MockProductsBloc();
    mockCartBloc = MockCartBloc();

    when(() => mockProductsBloc.stream)
        .thenAnswer((_) => const Stream<ProductsState>.empty());
    when(() => mockProductsBloc.state).thenReturn(const ProductsState());
    when(() => mockProductsBloc.add(any())).thenReturn(null);
    when(() => mockProductsBloc.close()).thenAnswer((_) async {});

    when(() => mockCartBloc.stream)
        .thenAnswer((_) => const Stream<CartState>.empty());
    when(() => mockCartBloc.state).thenReturn(const CartState());
    when(() => mockCartBloc.add(any())).thenReturn(null);
    when(() => mockCartBloc.close()).thenAnswer((_) async {});
  });

  tearDown(() async {
    await mockProductsBloc.close();
    await mockCartBloc.close();
  });

  Widget createWidget() {
    return EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ru')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      startLocale: const Locale('en'),
      saveLocale: false,
      useOnlyLangCode: true,
      ignorePluralRules: false,
      child: Builder(
        builder: (context) {
          debugPrint('ProductPage home builder called');
          return MaterialApp(
            locale: context.locale,
            supportedLocales: context.supportedLocales,
            localizationsDelegates: [
              ...context.localizationDelegates,
              ...GlobalMaterialLocalizations.delegates,
            ],
            home: MultiBlocProvider(
              providers: [
                BlocProvider<ProductsBloc>.value(value: mockProductsBloc),
                BlocProvider<CartBloc>.value(value: mockCartBloc),
              ],
              child: const Scaffold(body: ProductPage(id: '1')),
            ),
          );
        },
      ),
    );
  }

  group('ProductPage Tests', () {
    testWidgets('ProductPage displays product information when loaded', (
      tester,
    ) async {
      const testProduct = ProductEntity(
        id: 1,
        title: 'Test Product',
        price: 20,
        description: 'This is a test product description.',
        category: 'Test Category',
        images: ['image1.jpg', 'image2.jpg'],
      );

      final loadedState = const ProductsState(
        product: testProduct,
        isProductLoading: false,
      );

      when(() => mockProductsBloc.state).thenReturn(loadedState);

      await tester.pumpWidget(createWidget());
      await tester.pump();

      expect(find.byType(ProductPage), findsOneWidget);
      expect(find.byType(AboutProduct), findsOneWidget);
      expect(find.text(testProduct.title), findsOneWidget);
      expect(find.text('\$${testProduct.price}'), findsOneWidget);
      expect(find.text(testProduct.description!), findsOneWidget);

      expect(tester.takeException(), isNull);
    });

    testWidgets('ProductPage shows loading indicator when product is loading', (
      tester,
    ) async {
      const loadingState = ProductsState(isProductLoading: true);

      when(() => mockProductsBloc.state).thenReturn(loadingState);

      await tester.pumpWidget(
        EasyLocalization(
          supportedLocales: const [Locale('en'), Locale('ru')],
          path: 'assets/translations',
          fallbackLocale: const Locale('en'),
          startLocale: const Locale('en'),
          saveLocale: false,
          useOnlyLangCode: true,
          ignorePluralRules: false,
          child: MaterialApp(
            home: MultiBlocProvider(
              providers: [
                BlocProvider<ProductsBloc>.value(value: mockProductsBloc),
                BlocProvider<CartBloc>.value(value: mockCartBloc),
              ],
              child: const Scaffold(body: ProductPage(id: '1')),
            ),
          ),
        ),
      );

      await tester.pump();

      expect(find.byType(ProductPage), findsOneWidget);
      expect(find.byType(AboutProduct), findsOneWidget);
      expect(find.byType(AppLoader), findsOneWidget);
    });
  });
}
