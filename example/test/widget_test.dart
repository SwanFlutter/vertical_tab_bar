import 'package:example/sidebar_custom_header_example.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('sidebar theme demo is reachable and works in both themes', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 720);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MaterialApp(home: SidebarCustomHeaderPage()));
    await tester.pumpAndSettle();

    expect(find.text('مدیک‌پلن'), findsOneWidget);
    await tester.tap(find.text('مشاهده دموی کامل تم Sidebar'));
    await tester.pumpAndSettle();

    expect(find.text('دموی کامل تم Sidebar'), findsOneWidget);
    expect(find.text('موارد قابل بررسی'), findsOneWidget);
    await tester.tap(find.byTooltip('حالت تاریک'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('حالت روشن'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
