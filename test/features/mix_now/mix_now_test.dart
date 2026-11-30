import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/auth_test_setup.dart';
import '../../support/journal_storage_test_setup.dart';

void main() {
  setUp(setUpJournalStorage);

  testWidgets(
    'updates drink matches when Pantry ingredients are added/deleted',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(testMainApp());
      await tester.pumpAndSettle();
      await tester.tap(find.text('Pha ngay').last);
      await tester.pumpAndSettle();

      expect(find.text('Có sẵn 8 nguyên liệu · 0 pha ngay'), findsOneWidget);
      final mojito = find.text('Mojito không cồn');
      await tester.ensureVisible(mojito);
      await tester.pumpAndSettle();
      final mojitoCard = find.byKey(
        const ValueKey('mix-recommendation-non-alcoholic-mojito'),
      );
      expect(
        find.descendant(
          of: mojitoCard,
          matching: find.text('1/4 nguyên liệu · 25%'),
        ),
        findsOneWidget,
      );

      await tester.tap(find.text('Nguyên liệu').last);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('pantry-add-button')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const ValueKey('pantry-name-field')),
        'Chanh xanh',
      );
      await tester.enterText(
        find.byKey(const ValueKey('pantry-quantity-field')),
        '2',
      );
      await tester.enterText(
        find.byKey(const ValueKey('pantry-unit-field')),
        'quả',
      );
      await tester.tap(find.byKey(const ValueKey('pantry-save-button')));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Pha ngay').last);
      await tester.pumpAndSettle();
      expect(find.text('Có sẵn 9 nguyên liệu · 0 pha ngay'), findsOneWidget);
      final updatedMojito = find.text('Mojito không cồn');
      await tester.ensureVisible(updatedMojito);
      await tester.pumpAndSettle();
      final updatedMojitoCard = find.byKey(
        const ValueKey('mix-recommendation-non-alcoholic-mojito'),
      );
      expect(
        find.descendant(
          of: updatedMojitoCard,
          matching: find.text('2/4 nguyên liệu · 50%'),
        ),
        findsOneWidget,
      );

      await tester.tap(find.text('Nguyên liệu').last);
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Xóa Chanh xanh'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Xóa').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Pha ngay').last);
      await tester.pumpAndSettle();

      expect(find.text('Có sẵn 8 nguyên liệu · 0 pha ngay'), findsOneWidget);
      final restoredMojito = find.text('Mojito không cồn');
      await tester.ensureVisible(restoredMojito);
      await tester.pumpAndSettle();
      final restoredMojitoCard = find.byKey(
        const ValueKey('mix-recommendation-non-alcoholic-mojito'),
      );
      expect(
        find.descendant(
          of: restoredMojitoCard,
          matching: find.text('1/4 nguyên liệu · 25%'),
        ),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'searches and filters recipes, opens details, and links to Practice',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(testMainApp());
      await tester.pumpAndSettle();
      await tester.tap(find.text('Pha ngay').last);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('mix-search-toggle')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const ValueKey('mix-search-field')),
        'mojito',
      );
      await tester.pumpAndSettle();
      expect(find.text('Mojito không cồn'), findsOneWidget);
      expect(find.text('Trà đào cam sả'), findsNothing);

      await tester.tap(find.byTooltip('Xóa tìm kiếm'));
      await tester.pumpAndSettle();
      final readyFilter = find.byKey(
        const ValueKey('mix-category-Pha được ngay'),
      );
      await tester.tap(readyFilter);
      await tester.pumpAndSettle();
      expect(find.text('Chưa có gợi ý phù hợp'), findsOneWidget);

      final missingFilter = find.byKey(
        const ValueKey('mix-category-Thiếu nguyên liệu'),
      );
      await tester.drag(
        find.byKey(const ValueKey('mix-availability-filter-list')),
        const Offset(-320, 0),
      );
      await tester.pumpAndSettle();
      await tester.tap(missingFilter);
      await tester.pumpAndSettle();
      expect(find.text('Mojito không cồn'), findsOneWidget);
      expect(find.text('Cà phê sữa đá'), findsOneWidget);

      final mojito = find.text('Mojito không cồn');
      await tester.ensureVisible(mojito);
      await tester.pumpAndSettle();
      await tester.tap(mojito);
      await tester.pumpAndSettle();
      expect(find.text('Nguyên liệu'), findsOneWidget);
      expect(find.text('Lá bạc hà'), findsOneWidget);
      expect(find.text('Cách pha'), findsOneWidget);

      final practiceButton = find.byKey(const ValueKey('mix-practice-button'));
      await tester.ensureVisible(practiceButton);
      await tester.pumpAndSettle();
      await tester.tap(practiceButton);
      await tester.pumpAndSettle();
      expect(find.text('Mojito không cồn'), findsOneWidget);
      expect(find.text('Bước 1/3'), findsOneWidget);
    },
  );
}
