import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vertical_tab_bar/vertical_tab_bar.dart';

import 'package:example/main.dart';
import 'package:example/sidebar_with_brand_example.dart';

Future<void> pumpFrames(WidgetTester tester, {int frames = 45}) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 16));
    final ex = tester.takeException();
    expect(ex, isNull, reason: 'exception at frame $i: $ex');
  }
}

void main() {
  testWidgets('MAIN EXAMPLE: drawer opens/closes without overflow on phone',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(400, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    // باز کردن اسلایدر/کشو
    await tester.tap(find.byIcon(Icons.menu));
    await pumpFrames(tester);
    await tester.pumpAndSettle();

    // بستن با ضربه بیرون از کشو (سمت راست)
    await tester.tapAt(const Offset(380, 400));
    await pumpFrames(tester);
    await tester.pumpAndSettle();
  });

  testWidgets('SIDEBAR EXAMPLE: collapse/expand without overflow',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(1100, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const SidebarWithBrandPage());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    // جمع کردن سایدبار
    await tester.tap(find.byIcon(Icons.chevron_left_rounded));
    await pumpFrames(tester);
    await tester.pumpAndSettle();

    // باز کردن دوباره
    await tester.tap(find.byIcon(Icons.chevron_right_rounded));
    await pumpFrames(tester);
    await tester.pumpAndSettle();
  });

  testWidgets('SIDEBAR EXAMPLE: dark mode actually changes sidebar theme',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(1100, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const SidebarWithBrandPage());
    await tester.pumpAndSettle();

    Color sidebarColor() {
      final sidebar = find.byType(Sidebar);
      expect(sidebar, findsOneWidget);
      final container = tester
          .widgetList<AnimatedContainer>(
            find.descendant(
              of: sidebar,
              matching: find.byType(AnimatedContainer),
            ),
          )
          .first;
      return (container.decoration as BoxDecoration).color!;
    }

    final lightColor = sidebarColor();

    // دکمه تغییر تم در صفحه اول
    await tester.tap(find.text('حالت تاریک'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    final darkColor = sidebarColor();

    expect(lightColor, const Color(0xFFF3F3F3), reason: 'light bg');
    expect(darkColor, const Color(0xFF202020), reason: 'dark bg');
  });
}
