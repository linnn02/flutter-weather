// integration_test/app_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:weather_outfit_advisor/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  Future<void> settleWithoutWaitingForAnimations(WidgetTester tester) async {
    // The weather screen can keep a shimmer/loading animation alive while the
    // network request is pending. pumpAndSettle would wait forever in CI.
    await tester.pump(const Duration(seconds: 3));
  }

  group('App Integration Tests', () {
    testWidgets('App launches and shows bottom navigation', (tester) async {
      app.main();
      await settleWithoutWaitingForAnimations(tester);

      // Bottom nav should be visible
      expect(find.text('Погода'), findsOneWidget);
      expect(find.text('Прогноз'), findsOneWidget);
      expect(find.text('Гардероб'), findsOneWidget);
      expect(find.text('Карта'), findsOneWidget);
      expect(find.text('Города'), findsOneWidget);
      expect(find.text('Опции'), findsOneWidget);
    });

    testWidgets('Navigation between tabs works', (tester) async {
      app.main();
      await settleWithoutWaitingForAnimations(tester);

      // Navigate to Forecast
      await tester.tap(find.text('Прогноз'));
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('Подробный прогноз'), findsOneWidget);

      // Navigate to Settings
      await tester.tap(find.text('Опции'));
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('Настройки'), findsWidgets);

      // Navigate to Favorites
      await tester.tap(find.text('Города'));
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('Избранные города'), findsOneWidget);

      // Navigate back to Home
      await tester.tap(find.text('Погода'));
      await tester.pump(const Duration(seconds: 1));
    });

    testWidgets('Search bar is visible on home screen', (tester) async {
      app.main();
      await settleWithoutWaitingForAnimations(tester);

      expect(find.text('Поиск города...'), findsOneWidget);
    });

    testWidgets('Settings screen shows theme selector', (tester) async {
      app.main();
      await settleWithoutWaitingForAnimations(tester);

      await tester.tap(find.text('Опции'));
      await tester.pump(const Duration(seconds: 1));

      expect(find.text('Светлая'), findsOneWidget);
      expect(find.text('Тёмная'), findsOneWidget);
      expect(find.text('Авто'), findsOneWidget);
    });

    testWidgets('Can toggle dark theme', (tester) async {
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 3));

      await tester.tap(find.text('Опции'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Тёмная'));
      await tester.pump(const Duration(seconds: 1));

      // Switch back
      await tester.tap(find.text('Светлая'));
      await tester.pump(const Duration(seconds: 1));
    });

    testWidgets('Favorites screen shows add button', (tester) async {
      app.main();
      await settleWithoutWaitingForAnimations(tester);

      await tester.tap(find.text('Города'));
      await tester.pump(const Duration(seconds: 1));

      expect(find.byIcon(Icons.add), findsOneWidget);
    });

    testWidgets('Can open add city dialog in favorites', (tester) async {
      app.main();
      await settleWithoutWaitingForAnimations(tester);

      await tester.tap(find.text('Города'));
      await tester.pump(const Duration(seconds: 1));

      await tester.tap(find.byIcon(Icons.add));
      await tester.pump(const Duration(seconds: 1));

      expect(find.text('Добавить город'), findsOneWidget);
      expect(find.byType(AlertDialog), findsOneWidget);
    });
  });
}
