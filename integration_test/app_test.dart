// integration_test/app_test.dart
import 'package:flutter/material.dart';
import 'dart:ui' as ui;
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:weather_outfit_advisor/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  Future<void> launchApp(WidgetTester tester) async {
    // Keep the test binding's error handlers intact even if application code
    // changes them in the future. Flutter test uses these handlers to report
    // real framework errors, so this is restoration rather than suppression.
    final originalFlutterErrorHandler = FlutterError.onError;
    final originalPlatformErrorHandler = ui.PlatformDispatcher.instance.onError;
    addTearDown(() {
      FlutterError.onError = originalFlutterErrorHandler;
      ui.PlatformDispatcher.instance.onError = originalPlatformErrorHandler;
    });

    await app.main().timeout(
          const Duration(seconds: 30),
          onTimeout: () => throw TestFailure(
            'Приложение не завершило инициализацию за 30 секунд. '
            'Проверьте Firebase, локальное хранилище и тестовый режим.',
          ),
        );
    await tester.pump();
    await tester.pump(const Duration(seconds: 3));
  }

  Future<void> pumpWithoutWaitingForAnimations(WidgetTester tester) async {
    // The weather screen can keep a shimmer/loading animation alive while the
    // network request is pending. pumpAndSettle would wait forever in CI.
    await tester.pump(const Duration(seconds: 1));
  }

  group('App Integration Tests', () {
    testWidgets('App launches and shows bottom navigation', (tester) async {
      await launchApp(tester);

      // Bottom nav should be visible
      expect(find.text('Погода'), findsOneWidget);
      expect(find.text('Прогноз'), findsOneWidget);
      expect(find.text('Гардероб'), findsOneWidget);
      expect(find.text('Карта'), findsOneWidget);
      expect(find.text('Города'), findsOneWidget);
      expect(find.text('Опции'), findsOneWidget);
    });

    testWidgets('Navigation between tabs works', (tester) async {
      await launchApp(tester);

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
      await launchApp(tester);

      expect(find.text('Поиск города...'), findsOneWidget);
    });

    testWidgets('Settings screen shows theme selector', (tester) async {
      await launchApp(tester);

      await tester.tap(find.text('Опции'));
      await tester.pump(const Duration(seconds: 1));

      final themeSelector = tester.widget<DropdownButton<ThemeMode>>(
        find.byType(DropdownButton<ThemeMode>),
      );
      final themeItems = themeSelector.items!;
      expect(
        themeItems.map((item) => item.value),
        [ThemeMode.system, ThemeMode.light, ThemeMode.dark],
      );
      expect(
        themeItems.map((item) => item.key),
        [
          const ValueKey('theme_system'),
          const ValueKey('theme_light'),
          const ValueKey('theme_dark'),
        ],
      );
      expect(
        themeItems.map((item) => (item.child as Text).data),
        ['Авто', 'Светлая', 'Темная'],
      );
    });

    testWidgets('Can toggle dark theme', (tester) async {
      await launchApp(tester);

      await tester.tap(find.text('Опции'));
      await pumpWithoutWaitingForAnimations(tester);

      await tester.tap(find.byType(DropdownButton<ThemeMode>));
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('theme_dark')));
      await tester.pump(const Duration(seconds: 1));
      expect(
        Theme.of(tester.element(find.text('Тема приложения'))).brightness,
        Brightness.dark,
      );

      // Switch back
      await tester.tap(find.byType(DropdownButton<ThemeMode>));
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('theme_light')));
      await tester.pump(const Duration(seconds: 1));
      expect(
        Theme.of(tester.element(find.text('Тема приложения'))).brightness,
        Brightness.light,
      );
    });

    testWidgets('Favorites screen shows add button', (tester) async {
      await launchApp(tester);

      await tester.tap(find.text('Города'));
      await tester.pump(const Duration(seconds: 1));

      expect(
        find.byKey(const ValueKey('favorites_add_city_button')),
        findsOneWidget,
      );
    });

    testWidgets('Can open add city dialog in favorites', (tester) async {
      await launchApp(tester);

      await tester.tap(find.text('Города'));
      await tester.pump(const Duration(seconds: 1));

      await tester.tap(
        find.byKey(const ValueKey('favorites_add_city_button')),
      );
      await tester.pump(const Duration(seconds: 1));

      final dialog = find.byKey(const ValueKey('add_city_dialog'));
      expect(dialog, findsOneWidget);
      expect(
        find.descendant(of: dialog, matching: find.text('Добавить город')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: dialog, matching: find.byType(TextField)),
        findsOneWidget,
      );
    });
  });
}
