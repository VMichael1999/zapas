import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:zapas/core/theme/z_theme.dart';
import 'package:zapas/core/widgets/qty_stepper.dart';
import 'package:zapas/core/widgets/size_chip.dart';
import 'package:zapas/core/widgets/spotlight_carousel.dart';
import 'package:zapas/features/catalog/data/datasources/catalog_local_datasource.dart';
import 'package:zapas/l10n/generated/app_localizations.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    theme: ZTheme.dark,
    locale: const Locale('es'),
    supportedLocales: const [Locale('es')],
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    home: Scaffold(body: Center(child: child)),
  );
}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('SpotlightCarousel avanza el índice automáticamente y cierra ciclo',
      (tester) async {
    final products = CatalogLocalDataSourceImpl.demoProducts.take(3).toList();
    final key = GlobalKey<SpotlightCarouselState>();

    await tester.pumpWidget(
      _wrap(
        SpotlightCarousel(
          key: key,
          products: products,
          brandNameBuilder: (_) => 'Nike',
          colorwayBuilder: (p) =>
              CatalogLocalDataSourceImpl.demoColorways[p.colorwayIds.first]!,
          isFavoriteBuilder: (_) => false,
          onProductTap: (_) {},
          onFavoriteTap: (_) {},
          onQuickAddTap: (_) {},
          autoPlayInterval: const Duration(milliseconds: 1000),
        ),
      ),
    );

    expect(key.currentState!.activeIndex, 0);

    // Avanza 3 veces -> 1, 2, 0 (ciclo cerrado)
    await tester.pump(const Duration(milliseconds: 1050));
    await tester.pump(const Duration(milliseconds: 650));
    expect(key.currentState!.activeIndex, 1);

    await tester.pump(const Duration(milliseconds: 1050));
    await tester.pump(const Duration(milliseconds: 650));
    expect(key.currentState!.activeIndex, 2);

    await tester.pump(const Duration(milliseconds: 1050));
    await tester.pump(const Duration(milliseconds: 650));
    expect(key.currentState!.activeIndex, 0);
  });

  testWidgets('SizeChip agotado no responde al toque', (tester) async {
    var tapped = false;

    await tester.pumpWidget(
      _wrap(
        SizeChip(
          label: '38',
          selected: false,
          outOfStock: true,
          onTap: () => tapped = true,
        ),
      ),
    );

    await tester.tap(find.text('38'));
    await tester.pump();
    expect(tapped, isFalse);
  });

  testWidgets('QtyStepper no baja de cero', (tester) async {
    var qty = 0;

    await tester.pumpWidget(
      _wrap(
        StatefulBuilder(
          builder: (context, setState) => QtyStepper(
            quantity: qty,
            onDecrement: () => setState(() => qty--),
            onIncrement: () => setState(() => qty++),
          ),
        ),
      ),
    );

    await tester.tap(find.bySemanticsLabel('Quitar uno'));
    await tester.pump();
    expect(qty, 0);

    await tester.tap(find.bySemanticsLabel('Agregar uno'));
    await tester.pump();
    expect(qty, 1);
  });
}
