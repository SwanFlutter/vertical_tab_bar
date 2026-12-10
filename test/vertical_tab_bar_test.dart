import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vertical_tab_bar/vertical_tab_bar.dart';

// ── Helpers ────────────────────────────────────────────────────────────────

void setSize(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
}

const _tabs = [
  DrawerListTile(title: 'داشبورد', icon: Icon(Icons.home)),
  DrawerListTile(title: 'تنظیمات', icon: Icon(Icons.settings)),
  DrawerListTile(title: 'پروفایل', icon: Icon(Icons.person)),
];

const _pages = [
  Center(child: Text('page 0')),
  Center(child: Text('page 1')),
  Center(child: Text('page 2')),
];

Widget _vtb({
  VerticalTabBarTheme? theme,
  List<DrawerListTile>? tabs,
  List<Widget>? pages,
  Widget? sidebarHeader,
  Widget? drawerHeader,
  Widget? drawerFooter,
  bool enableDrawerMode = true,
  int? selectedIndex,
  ValueChanged<int>? onTabChanged,
  bool keepAlivePages = false,
  VerticalTabBarTabBuilder? tabBuilder,
  Widget? emptyState,
}) {
  return MaterialApp(
    theme: ThemeData(useMaterial3: true),
    home: VerticalTabBar(
      drawerListTiles: tabs ?? _tabs,
      pages: pages ?? _pages,
      appBarTitle: const Text('اپلیکیشن'),
      theme: theme,
      sidebarHeader: sidebarHeader,
      drawerHeader: drawerHeader,
      drawerFooter: drawerFooter,
      enableDrawerMode: enableDrawerMode,
      selectedIndex: selectedIndex,
      onTabChanged: onTabChanged,
      keepAlivePages: keepAlivePages,
      tabBuilder: tabBuilder,
      emptyState: emptyState,
    ),
  );
}

void main() {
  // ════════════════════════════ VerticalTabBar ═══════════════════════════
  group('VerticalTabBar', () {
    testWidgets('renders sidebar mode on wide screens', (tester) async {
      setSize(tester, const Size(1200, 800));
      await tester.pumpWidget(_vtb());
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('sidebar')), findsOneWidget);
      expect(find.byType(Drawer), findsNothing);
      expect(find.byIcon(Icons.menu), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('renders drawer mode on narrow screens', (tester) async {
      setSize(tester, const Size(420, 800));
      await tester.pumpWidget(_vtb());
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('sidebar')), findsNothing);
      expect(find.byIcon(Icons.menu), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('drawer opens and closes without overflow', (tester) async {
      setSize(tester, const Size(420, 800));
      await tester.pumpWidget(_vtb());
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.menu));
      for (var i = 0; i < 30; i++) {
        await tester.pump(const Duration(milliseconds: 16));
        expect(tester.takeException(), isNull, reason: 'opening frame $i');
      }
      await tester.pumpAndSettle();
      expect(find.byType(Drawer), findsOneWidget);

      await tester.tapAt(const Offset(400, 400));
      for (var i = 0; i < 30; i++) {
        await tester.pump(const Duration(milliseconds: 16));
        expect(tester.takeException(), isNull, reason: 'closing frame $i');
      }
      await tester.pumpAndSettle();
    });

    testWidgets('tiny height with big drawer header/footer does not overflow',
        (tester) async {
      setSize(tester, const Size(400, 300));
      await tester.pumpWidget(_vtb(
        drawerHeader: Container(height: 200, color: Colors.amber),
        drawerFooter: Container(height: 150, color: Colors.green),
      ));
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.menu));
      for (var i = 0; i < 40; i++) {
        await tester.pump(const Duration(milliseconds: 16));
        expect(tester.takeException(), isNull, reason: 'frame $i');
      }
      await tester.pumpAndSettle();
    });

    testWidgets('tapping a tab switches the page and fires onTabChanged',
        (tester) async {
      setSize(tester, const Size(1200, 800));
      final changed = <int>[];
      await tester.pumpWidget(_vtb(onTabChanged: changed.add));
      await tester.pumpAndSettle();

      expect(find.text('page 0'), findsOneWidget);
      await tester.tap(find.text('تنظیمات'));
      await tester.pumpAndSettle();

      expect(find.text('page 1'), findsOneWidget);
      expect(find.text('page 0'), findsNothing);
      expect(changed, [1]);
    });

    testWidgets('controlled selectedIndex follows the parent', (tester) async {
      setSize(tester, const Size(1200, 800));
      await tester.pumpWidget(_vtb(selectedIndex: 2));
      await tester.pumpAndSettle();

      expect(find.text('page 2'), findsOneWidget);
    });

    testWidgets('action tab calls onTap without changing selection',
        (tester) async {
      setSize(tester, const Size(1200, 800));
      var actionCalled = 0;
      await tester.pumpWidget(_vtb(tabs: [
        _tabs[0],
        DrawerListTile(
          title: 'عملیات',
          icon: const Icon(Icons.bolt),
          isAction: true,
          onTap: () => actionCalled++,
        ),
      ], pages: [
        _pages[0],
        _pages[1],
      ]));
      await tester.pumpAndSettle();

      await tester.tap(find.text('عملیات'));
      await tester.pumpAndSettle();
      expect(actionCalled, 1);
      expect(find.text('page 0'), findsOneWidget);
    });

    testWidgets('keepAlivePages keeps all pages in tree', (tester) async {
      setSize(tester, const Size(1200, 800));
      await tester.pumpWidget(_vtb(keepAlivePages: true));
      await tester.pumpAndSettle();

      // همه صفحات در Stack هستند (فقط یکی visible)
      expect(find.text('page 0', skipOffstage: false), findsOneWidget);
      expect(find.text('page 1', skipOffstage: false), findsOneWidget);
      expect(find.text('page 2', skipOffstage: false), findsOneWidget);
    });

    testWidgets('empty content shows empty state', (tester) async {
      setSize(tester, const Size(1200, 800));
      await tester.pumpWidget(_vtb(
        tabs: const [],
        pages: const [],
        emptyState: const Text('خالی است'),
      ));
      await tester.pumpAndSettle();

      expect(find.text('خالی است'), findsOneWidget);
    });

    test('mismatched lengths are rejected by assert', () {
      expect(
        () => _vtb(tabs: _tabs, pages: [_pages[0]]),
        throwsAssertionError,
      );
    });

    testWidgets('tabBuilder customizes tab content', (tester) async {
      setSize(tester, const Size(1200, 800));
      await tester.pumpWidget(_vtb(
        tabBuilder: (context, index, isSelected, item, isInDrawer) =>
            Text('custom-${item.title}-$isSelected'),
      ));
      await tester.pumpAndSettle();

      expect(find.text('custom-داشبورد-true'), findsOneWidget);
      expect(find.text('custom-تنظیمات-false'), findsOneWidget);
    });

    testWidgets('RTL renders without overflow', (tester) async {
      setSize(tester, const Size(1200, 800));
      await tester.pumpWidget(MaterialApp(
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: VerticalTabBar(
            drawerListTiles: _tabs,
            pages: _pages,
            appBarTitle: const Text('اپ'),
          ),
        ),
      ));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });

    testWidgets('responsive resize wide → narrow → wide', (tester) async {
      setSize(tester, const Size(1280, 800));
      await tester.pumpWidget(_vtb());
      await tester.pumpAndSettle();

      tester.view.physicalSize = const Size(400, 800);
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.menu), findsOneWidget);

      tester.view.physicalSize = const Size(1280, 800);
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('sidebar')), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('badges render on tabs', (tester) async {
      setSize(tester, const Size(1200, 800));
      await tester.pumpWidget(_vtb(tabs: [
        const DrawerListTile(
          title: 'پیام‌ها',
          icon: Icon(Icons.message),
          badge: TabBadge(count: 5),
        ),
        const DrawerListTile(
          title: 'اعلان',
          icon: Icon(Icons.notifications),
          badge: TabBadge.dot(),
        ),
      ], pages: [
        _pages[0],
        _pages[1],
      ]));
      await tester.pumpAndSettle();

      expect(find.byType(TabBadge), findsNWidgets(2));
      expect(find.text('5'), findsOneWidget);
    });
  });

  // ════════════════ theme is respected (light & dark) ═══════════════════
  group('VerticalTabBar theming', () {
    testWidgets('dark MaterialApp theme drives tab bar colors',
        (tester) async {
      setSize(tester, const Size(1000, 700));
      await tester.pumpWidget(MaterialApp(
        themeMode: ThemeMode.dark,
        darkTheme: ThemeData.dark(),
        home: VerticalTabBar(
          drawerListTiles: _tabs,
          pages: _pages,
        ),
      ));
      await tester.pumpAndSettle();

      final sidebar = tester.widget<Container>(
        find.byKey(const ValueKey('sidebar')),
      );
      final bg = (sidebar.decoration as BoxDecoration).color!;
      // Dar mode: نباید سفید باشد
      expect(bg, isNot(Colors.white));

      final iconTheme = IconTheme.of(tester.element(find.byIcon(Icons.home)));
      expect(iconTheme.color, isNot(Colors.black));

      final textColor = DefaultTextStyle.of(
        tester.element(find.text('تنظیمات')),
      ).style.color;
      expect(textColor, isNot(Colors.black54));
    });

    testWidgets('VerticalTabBarTheme overrides everything', (tester) async {
      setSize(tester, const Size(1000, 700));
      const selectedColor = Color(0xFF112233);
      const unselectedColor = Color(0xFF445566);
      const indicator = Color(0xFF778899);
      const textColor = Color(0xFFAABBCC);
      const iconColor = Color(0xFFCCBBAA);

      await tester.pumpWidget(_vtb(
        theme: const VerticalTabBarTheme(
          selectedTabDecoration: BoxDecoration(color: selectedColor),
          unselectedTabDecoration: BoxDecoration(color: unselectedColor),
          indicatorColor: indicator,
          selectedTextStyle: TextStyle(color: textColor),
          selectedIconColor: iconColor,
        ),
      ));
      await tester.pumpAndSettle();

      final colors = tester
          .widgetList<AnimatedContainer>(find.byType(AnimatedContainer))
          .map((w) => (w.decoration as BoxDecoration?)?.color)
          .toSet();
      expect(colors, contains(selectedColor));
      expect(colors, contains(unselectedColor));
      expect(colors, contains(indicator));

      final style = tester
          .widget<AnimatedDefaultTextStyle>(
            find
                .ancestor(
                  of: find.text('داشبورد'),
                  matching: find.byType(AnimatedDefaultTextStyle),
                )
                .first,
          )
          .style;
      expect(style.color, textColor);

      final iconTheme = IconTheme.of(tester.element(find.byIcon(Icons.home)));
      expect(iconTheme.color, iconColor);
    });

    testWidgets('theme reaches tabs inside the drawer', (tester) async {
      setSize(tester, const Size(420, 800));
      await tester.pumpWidget(_vtb(
        theme: const VerticalTabBarTheme(
          selectedTextStyle: TextStyle(color: Color(0xFFAA0000)),
          unselectedTextStyle: TextStyle(color: Color(0xFF00AA00)),
          selectedIconColor: Color(0xFF0000AA),
          unselectedIconColor: Color(0xFFAAAA00),
        ),
      ));
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.menu));
      await tester.pumpAndSettle();

      final drawer = find.byType(Drawer);
      final style = DefaultTextStyle.of(
        tester.element(
          find.descendant(of: drawer, matching: find.text('داشبورد')),
        ),
      ).style;
      expect(style.color, const Color(0xFFAA0000));

      final iconTheme = IconTheme.of(
        tester.element(
          find.descendant(of: drawer, matching: find.byIcon(Icons.settings)),
        ),
      );
      expect(iconTheme.color, const Color(0xFFAAAA00));
    });

    test('linearGradient / radialGradient / solid factories', () {
      final linear = VerticalTabBarTheme.linearGradient(
        gradientColors: [Colors.red, Colors.blue],
      );
      expect(linear.selectedTabDecoration!.gradient, isA<LinearGradient>());

      final radial = VerticalTabBarTheme.radialGradient(
        gradientColors: [Colors.red, Colors.blue],
      );
      expect(radial.selectedTabDecoration!.gradient, isA<RadialGradient>());

      final solid = VerticalTabBarTheme.solid(selectedColor: Colors.green);
      expect(solid.selectedTabDecoration!.color, Colors.green);
    });
  });

  // ════════════════════════════════ Sidebar ═════════════════════════════
  group('Sidebar', () {
    Widget sidebarApp({
      bool initiallyExpanded = true,
      List<Widget>? pages,
      VerticalTabBarTheme? theme,
      String? userName,
      bool showLogoutButton = false,
      bool showHeader = true,
      Widget? customHeader,
      bool showBrandBackground = false,
      ValueChanged<bool>? onExpandedChanged,
      List<SidebarItem>? items,
    }) {
      return MaterialApp(
        home: Scaffold(
          body: Row(
            children: [
              SizedBox(
                width: 600,
                height: 500,
                child: VerticalTabBar.sidebar(
                  appTitle: const Text('اپ'),
                  initiallyExpanded: initiallyExpanded,
                  showHeader: showHeader,
                  customHeader: customHeader,
                  theme: theme,
                  showBrandBackground: showBrandBackground,
                  brandLogoLight: 'assets/brand/creator_logo.png',
                  pages: pages,
                  userName: userName,
                  showLogoutButton: showLogoutButton,
                  onExpandedChanged: onExpandedChanged,
                  items: items ??
                      [
                        SidebarItem(
                          icon: Icons.home_outlined,
                          selectedIcon: Icons.home,
                          label: 'خانه',
                          onTap: () {},
                          isSelected: true,
                        ),
                        SidebarItem(
                          icon: Icons.settings_outlined,
                          selectedIcon: Icons.settings,
                          label: 'تنظیمات',
                          onTap: () {},
                        ),
                      ],
                ),
              ),
              const Expanded(child: SizedBox()),
            ],
          ),
        ),
      );
    }

    testWidgets('renders items and toggles expand/collapse', (tester) async {
      setSize(tester, const Size(900, 600));
      final toggles = <bool>[];
      await tester.pumpWidget(sidebarApp(onExpandedChanged: toggles.add));
      await tester.pumpAndSettle();

      expect(find.text('خانه'), findsOneWidget);
      expect(find.text('تنظیمات'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.chevron_left_rounded));
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.chevron_right_rounded));
      await tester.pumpAndSettle();

      expect(toggles, [false, true]);
      expect(tester.takeException(), isNull);
    });

    testWidgets('shows footer with profile and logout action', (tester) async {
      setSize(tester, const Size(900, 600));
      var loggedOut = false;
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 600,
            height: 500,
            child: VerticalTabBar.sidebar(
              items: [
                SidebarItem(
                  icon: Icons.home_outlined,
                  selectedIcon: Icons.home,
                  label: 'خانه',
                  onTap: () {},
                ),
              ],
              userName: 'دکتر سارا احمدی',
              userSubtitle: 'متخصص داخلی',
              showLogoutButton: true,
              onLogout: () => loggedOut = true,
            ),
          ),
        ),
      ));
      await tester.pumpAndSettle();

      expect(find.text('دکتر سارا احمدی'), findsOneWidget);
      expect(find.text('متخصص داخلی'), findsOneWidget);
      expect(
        tester.getSize(find.byKey(const ValueKey('sidebarFooter'))).height,
        lessThanOrEqualTo(112),
      );
      expect(tester.getSize(find.byType(ListView)).height, greaterThan(250));

      await tester.tap(find.text('خروج از سیستم'));
      await tester.pumpAndSettle();
      expect(loggedOut, isTrue);
    });

    testWidgets('theme styles selected and unselected sidebar items', (
      tester,
    ) async {
      setSize(tester, const Size(900, 600));
      const selectedBackground = Color(0xFF112233);
      const unselectedBackground = Color(0xFF445566);
      const selectedText = Color(0xFF778899);
      const unselectedText = Color(0xFFAABBCC);
      const selectedIcon = Color(0xFF123456);
      const unselectedIcon = Color(0xFF654321);
      const sidebarTheme = VerticalTabBarTheme(
        selectedTabDecoration: BoxDecoration(color: selectedBackground),
        unselectedTabDecoration: BoxDecoration(color: unselectedBackground),
        selectedTextStyle: TextStyle(
          color: selectedText,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
        unselectedTextStyle: TextStyle(
          color: unselectedText,
          fontSize: 13,
        ),
        selectedIconColor: selectedIcon,
        unselectedIconColor: unselectedIcon,
        iconSize: 28,
        tabBorderRadius: BorderRadius.all(Radius.circular(14)),
        enableScaleAnimation: false,
      );

      await tester.pumpWidget(sidebarApp(theme: sidebarTheme));
      await tester.pumpAndSettle();

      final selectedDecoration = tester
          .widget<AnimatedContainer>(
            find
                .ancestor(
                  of: find.text('خانه'),
                  matching: find.byType(AnimatedContainer),
                )
                .first,
          )
          .decoration as BoxDecoration;
      final unselectedDecoration = tester
          .widget<AnimatedContainer>(
            find
                .ancestor(
                  of: find.text('تنظیمات'),
                  matching: find.byType(AnimatedContainer),
                )
                .first,
          )
          .decoration as BoxDecoration;

      expect(selectedDecoration.color, selectedBackground);
      expect(unselectedDecoration.color, unselectedBackground);
      expect(selectedDecoration.borderRadius, sidebarTheme.tabBorderRadius);
      expect(tester.widget<Text>(find.text('خانه')).style?.color, selectedText);
      expect(
        tester.widget<Text>(find.text('تنظیمات')).style?.color,
        unselectedText,
      );
      expect(tester.widget<Icon>(find.byIcon(Icons.home)).color, selectedIcon);
      expect(
        tester.widget<Icon>(find.byIcon(Icons.settings_outlined)).color,
        unselectedIcon,
      );
      expect(tester.widget<Icon>(find.byIcon(Icons.home)).size, 28);
    });

    testWidgets('short viewport does not overflow', (tester) async {
      setSize(tester, const Size(400, 220));
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: VerticalTabBar.sidebar(
            appTitle: const Text('اپ'),
            items: [
              SidebarItem(
                icon: Icons.home_outlined,
                selectedIcon: Icons.home,
                label: 'خانه',
                onTap: () {},
              ),
            ],
            userName: 'کاربر',
            showLogoutButton: true,
          ),
        ),
      ));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });

    testWidgets('pages show and switch by tapping items', (tester) async {
      setSize(tester, const Size(900, 600));
      var selected = 0;
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) => Row(
              children: [
                SizedBox(
                  width: 600,
                  height: 500,
                  child: VerticalTabBar.sidebar(
                    pages: const [
                      Center(child: Text('محتوای اول')),
                      Center(child: Text('محتوای دوم')),
                    ],
                    items: [
                      SidebarItem(
                        icon: Icons.home_outlined,
                        selectedIcon: Icons.home,
                        label: 'خانه',
                        onTap: () => setState(() => selected = 0),
                        isSelected: selected == 0,
                      ),
                      SidebarItem(
                        icon: Icons.settings_outlined,
                        selectedIcon: Icons.settings,
                        label: 'تنظیمات',
                        onTap: () => setState(() => selected = 1),
                        isSelected: selected == 1,
                      ),
                    ],
                  ),
                ),
                const Expanded(child: SizedBox()),
              ],
            ),
          ),
        ),
      ));
      await tester.pumpAndSettle();

      expect(find.text('محتوای اول'), findsOneWidget);
      await tester.tap(find.text('تنظیمات'));
      await tester.pumpAndSettle();
      expect(find.text('محتوای دوم'), findsOneWidget);
    });

    testWidgets('custom header replaces default header', (tester) async {
      setSize(tester, const Size(900, 600));
      await tester.pumpWidget(sidebarApp(
        customHeader: Container(
          height: 80,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.medical_services, size: 32),
              SizedBox(height: 4),
              Text('هدر سفارشی'),
            ],
          ),
        ),
      ));
      await tester.pumpAndSettle();

      expect(find.text('هدر سفارشی'), findsOneWidget);
      expect(find.text('اپ'), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('brand background renders without crash', (tester) async {
      setSize(tester, const Size(900, 600));
      await tester.pumpWidget(sidebarApp(showBrandBackground: true));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });

    testWidgets('disabled item routes to onDisabledTap', (tester) async {
      setSize(tester, const Size(900, 600));
      var disabledTapped = 0;
      var normalTapped = 0;
      await tester.pumpWidget(sidebarApp(items: [
        SidebarItem(
          icon: Icons.lock_outline,
          selectedIcon: Icons.lock,
          label: 'قفل',
          enabled: false,
          onTap: () => normalTapped++,
          onDisabledTap: () => disabledTapped++,
        ),
      ]));
      await tester.pumpAndSettle();

      await tester.tap(find.text('قفل'));
      await tester.pumpAndSettle();
      expect(disabledTapped, 1);
      expect(normalTapped, 0);
    });

    testWidgets('dynamic badgeBuilder updates with state', (tester) async {
      setSize(tester, const Size(900, 600));
      final count = ValueNotifier(2);
      addTearDown(count.dispose);

      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 600,
            height: 500,
            child: ValueListenableBuilder<int>(
              valueListenable: count,
              builder: (context, value, _) => VerticalTabBar.sidebar(
                items: [
                  SidebarItem(
                    icon: Icons.message_outlined,
                    selectedIcon: Icons.message,
                    label: 'پیام‌ها',
                    onTap: () {},
                    badgeBuilder: (context) => value > 0
                        ? TabBadge(count: value)
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ));
      await tester.pumpAndSettle();
      expect(find.text('2'), findsOneWidget);

      count.value = 7;
      await tester.pumpAndSettle();
      expect(find.text('7'), findsOneWidget);
    });
  });

  // ════════════════════════════════ TabBadge ═══════════════════════════
  group('TabBadge', () {
    testWidgets('count badge shows number', (tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: Scaffold(body: TabBadge(count: 12)),
      ));
      expect(find.text('12'), findsOneWidget);
    });

    testWidgets('count above maxCount shows maxCount+', (tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: Scaffold(body: TabBadge(count: 120, maxCount: 99)),
      ));
      expect(find.text('99+'), findsOneWidget);
    });

    testWidgets('dot badge renders a dot without text', (tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: Scaffold(body: TabBadge.dot()),
      ));
      expect(find.byType(Text), findsNothing);
      expect(tester.getSize(find.byType(Container)), const Size(10, 10));
    });

    testWidgets('custom child renders inside', (tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: Scaffold(
          body: TabBadge.custom(child: Icon(Icons.star)),
        ),
      ));
      expect(find.byIcon(Icons.star), findsOneWidget);
    });

    testWidgets('null count without child shows dot', (tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: Scaffold(body: TabBadge()),
      ));
      expect(find.byType(Text), findsNothing);
    });
  });

  // ═══════════════════════════════ LogoutButton ════════════════════════
  group('LogoutButton', () {
    testWidgets('renders text and fires callback', (tester) async {
      var pressed = 0;
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: LogoutButton(onPressed: () => pressed++, text: 'خروج'),
        ),
      ));
      expect(find.text('خروج'), findsOneWidget);
      expect(find.byIcon(Icons.logout), findsOneWidget);

      await tester.tap(find.text('خروج'));
      expect(pressed, 1);
    });
  });

  // ══════════════════════════════ ProfileSection ═══════════════════════
  group('ProfileSection', () {
    testWidgets('shows name, subtitle and avatar letter', (tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: Scaffold(
          body: ProfileSection(name: 'علی', subtitle: 'مدیر'),
        ),
      ));
      expect(find.text('علی'), findsOneWidget);
      expect(find.text('مدیر'), findsOneWidget);
      expect(find.text('ع'), findsOneWidget); // first letter avatar
    });

    testWidgets('uses custom avatar', (tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: Scaffold(
          body: ProfileSection(
            name: 'علی',
            avatar: Icon(Icons.face),
          ),
        ),
      ));
      expect(find.byIcon(Icons.face), findsOneWidget);
    });
  });

  // ═══════════════════════════════ MarqueeText ═════════════════════════
  group('MarqueeText', () {
    testWidgets('renders text', (tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 100,
            child: MarqueeText(
              text: 'یک متن طولانی برای تست مارکی',
              style: TextStyle(),
            ),
          ),
        ),
      ));
      expect(find.text('یک متن طولانی برای تست مارکی'), findsOneWidget);
    });

    testWidgets('hover on desktop starts and stops scrolling safely',
        (tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 80,
            child: MarqueeText(
              text: 'یک متن بسیار بسیار طولانی که قطعا سرریز می‌کند',
              style: TextStyle(fontSize: 14),
              isHovered: true,
            ),
          ),
        ),
      ));
      // چند فریم با تایمر
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 40));
      }
      expect(tester.takeException(), isNull);

      // توقف با تغییر ویجت
      await tester.pumpWidget(const MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 80,
            child: MarqueeText(
              text: 'یک متن بسیار بسیار طولانی که قطعا سرریز می‌کند',
              style: TextStyle(fontSize: 14),
              isHovered: false,
            ),
          ),
        ),
      ));
      await tester.pumpAndSettle();
    });
  });

  // ═════════════════════════ Models: DrawerListTile & SidebarItem ═══════
  group('models', () {
    test('DrawerListTile holds fields', () {
      const tile = DrawerListTile(
        title: 't',
        icon: Icon(Icons.home),
        isAction: true,
      );
      expect(tile.title, 't');
      expect(tile.isAction, isTrue);
      expect(tile.badge, isNull);
      expect(tile.trailing, isNull);
    });

    test('SidebarItem defaults', () {
      final item = SidebarItem(
        icon: Icons.home_outlined,
        selectedIcon: Icons.home,
        label: 'l',
        onTap: () {},
      );
      expect(item.isSelected, isFalse);
      expect(item.enabled, isTrue);
      expect(item.badge, isNull);
    });
  });
}
