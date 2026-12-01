import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:zapas/app.dart';
import 'package:zapas/core/database/app_database.dart';
import 'package:zapas/core/di/injection.dart';
import 'package:zapas/core/router/app_routes.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'flujo de compra completo: explorar -> detalle -> talla -> bolsa -> pago -> confirmado',
    (tester) async {
      await getIt.reset();
      configureDependencies();
      await getIt.unregister<AppDatabase>();
      getIt.registerLazySingleton<AppDatabase>(
        () => AppDatabase(NativeDatabase.memory()),
      );

      await tester.pumpWidget(
        const ZapasApp(initialLocation: AppRoutes.explore),
      );
      await tester.pumpAndSettle();

      // Explorar -> Detalle
      await tester.tap(find.text('Dunk Low Retro').first);
      await tester.pumpAndSettle();

      // Talla -> Agregar a la bolsa
      await tester.tap(find.text('43'));
      await tester.pump();
      await tester.tap(find.text('Agregar a la bolsa'));
      await tester.pumpAndSettle();

      // Bolsa -> Pago
      await tester.tap(find.bySemanticsLabel(RegExp('Bolsa')));
      await tester.pumpAndSettle();
      await tester.tap(find.textContaining('Continuar'));
      await tester.pumpAndSettle();

      // Pago -> Confirmado
      await tester.tap(find.textContaining('Pagar \$'));
      await tester.pumpAndSettle();

      expect(find.textContaining('confirmado'), findsOneWidget);
      expect(find.text('Seguir mi pedido'), findsOneWidget);

      await getIt<AppDatabase>().close();
      await getIt.reset();
    },
  );
}
