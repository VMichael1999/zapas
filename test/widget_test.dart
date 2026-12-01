import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:zapas/app.dart';
import 'package:zapas/core/database/app_database.dart';
import 'package:zapas/core/di/injection.dart';
import 'package:zapas/core/router/app_routes.dart';
import 'package:zapas/core/widgets/z_toast.dart';
import 'package:zapas/features/orders/presentation/bloc/orders_bloc.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  setUp(() async {
    await getIt.reset();
    configureDependencies();
    await getIt.unregister<AppDatabase>();
    getIt.registerLazySingleton<AppDatabase>(
      () => AppDatabase(NativeDatabase.memory()),
    );
  });

  tearDown(() async {
    ZToast.dismiss();
    await getIt<OrdersBloc>().close();
    await getIt<AppDatabase>().close();
    await getIt.reset();
  });

  testWidgets(
    'recorrido completo: explorar -> detalle -> talla -> bolsa -> pago -> confirmado',
    (tester) async {
      tester.view.physicalSize = const Size(440, 956);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const ZapasApp(initialLocation: AppRoutes.explore));
      await tester.pumpAndSettle();

      // 1. En Explorar, abrir Dunk Low Retro tocando directo en la tarjeta
      expect(find.text('Explorar'), findsOneWidget);
      await tester.tap(find.text('Dunk Low Retro').first);
      await tester.pumpAndSettle();

      // 2. En Detalle, elegir talla 43 y agregar a la bolsa
      expect(find.text('Sobre el modelo'), findsOneWidget);
      await tester.tap(find.text('43'));
      await tester.pump();
      await tester.tap(find.text('Agregar a la bolsa'));
      await tester.pumpAndSettle();

      // 3. Ir a la bolsa mediante el botón superior
      await tester.tap(find.bySemanticsLabel(RegExp('Bolsa')));
      await tester.pumpAndSettle();
      expect(find.text('Tu bolsa'), findsOneWidget);
      expect(find.text('Dunk Low Retro'), findsOneWidget);

      // 4. Continuar al pago
      await tester.tap(find.textContaining('Continuar'));
      await tester.pumpAndSettle();
      expect(find.text('Pago'), findsOneWidget);

      // 5. Aplicar cupón VERANO10 y pagar
      await tester.ensureVisible(find.text('VERANO10'));
      await tester.tap(find.text('VERANO10'));
      await tester.pumpAndSettle();
      await tester.tap(find.textContaining('Pagar \$'));
      await tester.pumpAndSettle();

      // 6. Pedido confirmado
      expect(find.textContaining('confirmado'), findsOneWidget);
      expect(find.text('Seguir mi pedido'), findsOneWidget);
      ZToast.dismiss();
      await tester.pump(const Duration(seconds: 8));
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump();
    },
  );
}
