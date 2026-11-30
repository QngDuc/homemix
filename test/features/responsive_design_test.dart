import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:homemix/app/router/app_router.dart';
import 'package:homemix/app/theme/app_theme.dart';

import '../support/auth_test_setup.dart';
import '../support/journal_storage_test_setup.dart';

void main() {
  const publicRoutes = ['/onboarding', '/login'];
  const protectedRoutes = [
    '/discover',
    '/discover/recipe/non-alcoholic-mojito',
    '/pantry',
    '/mix-now',
    '/learning',
  ];

  for (final route in [...publicRoutes, ...protectedRoutes]) {
    testWidgets('$route fits a narrow screen with larger text', (tester) async {
      setUpJournalStorage();
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final container = ProviderContainer(
        overrides: [
          testFirebaseAuthOverride(signedIn: protectedRoutes.contains(route)),
        ],
      );
      addTearDown(container.dispose);
      final router = container.read(appRouterProvider);
      router.go(route);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp.router(
            theme: AppTheme.light,
            routerConfig: router,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: const TextScaler.linear(1.6)),
              child: child!,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(router.routeInformationProvider.value.uri.path, route);
      expect(tester.takeException(), isNull);
    });
  }
}
