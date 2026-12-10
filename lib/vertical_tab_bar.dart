import 'package:material_ui/material_ui.dart';

import 'sidebar.dart';
import 'src/model/drawer_list_tile.dart';
import 'src/sidebar_item.dart';
import 'src/widgets/marquee_text.dart';
import 'vertical_tab_bar_theme.dart';

export 'sidebar.dart';
export 'src/model/drawer_list_tile.dart';
export 'src/sidebar_item.dart';
export 'src/widgets/widgets.dart';
export 'vertical_tab_bar_theme.dart';

typedef VerticalTabBarTabBuilder = Widget Function(
  BuildContext context,
  int index,
  bool isSelected,
  DrawerListTile item,
  bool isInDrawer,
);

/// Enhanced VerticalTabBar with responsive design and advanced theming
///
/// Features:
/// - Responsive: Drawer mode for mobile/tablet, sidebar for desktop
/// - Advanced theming: Supports gradients (linear, radial) and solid colors
/// - Smooth animations: All tab transitions are animated
/// - Customizable: Highly configurable spacing, colors, and behavior
class VerticalTabBar extends StatefulWidget {
  /// List of tabs to display
  final List<DrawerListTile> drawerListTiles;

  /// Pages corresponding to each tab
  final List<Widget> pages;

  /// Starting tab index when uncontrolled
  final int initialIndex;

  /// Current tab index (controlled mode). If set, [initialIndex] is ignored.
  final int? selectedIndex;

  /// Callback when user selects a tab
  final ValueChanged<int>? onTabChanged;

  /// Keep pages alive when switching tabs (preserves state)
  final bool keepAlivePages;

  /// Theme configuration (optional)
  final VerticalTabBarTheme? theme;

  /// Background color of the tab bar (deprecated, use theme instead)
  final Color? backgroundColor;

  /// Width of the tab bar in sidebar mode
  final double? widthTabBar;

  /// Height of the animated indicator
  final double? heightAnimatedBox;

  /// Width of the animated indicator
  final double? widthAnimatedBox;

  /// Height of each tab item
  final double? height;

  /// Horizontal padding for tabs (deprecated, use theme instead)
  final double horizontalPadding;

  /// Vertical padding for tabs (deprecated, use theme instead)
  final double verticalPadding;

  /// Selected tab color (deprecated, use theme instead).
  ///
  /// When omitted, follows the ambient theme: primary at low opacity in
  /// light mode, primary container in dark mode.
  final Color? tabColor;

  /// Unselected tab color (deprecated, use theme instead).
  ///
  /// When omitted, is transparent so the tab bar background shows through.
  final Color? colorMenu;

  /// Selected menu text/icon color (deprecated, use theme instead)
  final Color? colorSelectedMenu;

  /// Divider color for sidebar right border
  final Color? dividerColor;

  /// Show divider on the right side of sidebar
  final bool showDivider;

  /// Show divider between tabs
  final bool showTabDivider;

  /// Color of divider between tabs
  final Color? tabDividerColor;

  /// Mobile breakpoint in pixels (below this = drawer mode)
  final double mobileBreakpoint;

  /// Tablet breakpoint in pixels
  final double tabletBreakpoint;

  /// Enable drawer mode for mobile/tablet
  final bool enableDrawerMode;

  /// Width of the drawer
  final double drawerWidth;

  /// Show menu button in AppBar for mobile
  final bool showMenuButton;

  /// AppBar title for mobile/tablet mode
  final Widget? appBarTitle;

  /// Custom app bar for mobile mode
  final PreferredSizeWidget? customAppBar;

  /// Actions to display in the AppBar (e.g., language switcher, theme toggle)
  final List<Widget>? appBarActions;

  /// Optional header widget for sidebar mode
  final Widget? sidebarHeader;

  /// Optional footer widget for sidebar mode
  final Widget? sidebarFooter;

  /// Optional header widget for drawer mode
  final Widget? drawerHeader;

  /// Optional footer widget for drawer mode
  final Widget? drawerFooter;

  /// Optional builder to customize tab content
  final VerticalTabBarTabBuilder? tabBuilder;

  /// Widget shown when tabs/pages are empty or mismatched
  final Widget? emptyState;

  const VerticalTabBar({
    super.key,
    required this.drawerListTiles,
    required this.pages,
    this.initialIndex = 0,
    this.selectedIndex,
    this.onTabChanged,
    this.keepAlivePages = false,
    this.theme,
    this.backgroundColor,
    this.widthTabBar = 200,
    this.heightAnimatedBox = 50,
    this.widthAnimatedBox = 5,
    this.height = 60,
    this.horizontalPadding = 12,
    this.verticalPadding = 8,
    this.tabColor,
    this.colorMenu,
    this.colorSelectedMenu,
    this.dividerColor,
    this.showDivider = true,
    this.showTabDivider = false,
    this.tabDividerColor,
    this.mobileBreakpoint = 600,
    this.tabletBreakpoint = 900,
    this.enableDrawerMode = true,
    this.drawerWidth = 280,
    this.showMenuButton = true,
    this.appBarTitle,
    this.customAppBar,
    this.appBarActions,
    this.sidebarHeader,
    this.sidebarFooter,
    this.drawerHeader,
    this.drawerFooter,
    this.tabBuilder,
    this.emptyState,
  }) : assert(
          drawerListTiles.length == pages.length,
          'drawerListTiles and pages must have the same length.',
        );

  @override
  VerticalTabBarState createState() => VerticalTabBarState();

  static Widget sidebar({
    Widget? appTitle,
    required List<SidebarItem> items,
    Widget? logoIcon,
    bool showHeader = true,
    Widget? customHeader,
    Color primaryColor = const Color(0xFF0078D4),
    Color? secondaryColor,
    VerticalTabBarTheme? theme,
    Color? selectedItemColor,
    Color? selectedIconColor,
    Color? unselectedIconColor,
    Color? selectedTextColor,
    Color? unselectedTextColor,
    bool initiallyExpanded = true,
    ValueChanged<bool>? onExpandedChanged,
    Color? backgroundColorLight,
    Color? backgroundColorDark,
    Widget? footer,
    List<Widget>? pages,
    String? userName,
    String? userSubtitle,
    String? userImageUrl,
    Widget? userAvatar,
    bool showLogoutButton = false,
    VoidCallback? onLogout,
    String logoutText = 'خروج از سیستم',
    bool showBrandBackground = false,
    String? brandLogoLight,
    String? brandLogoDark,
    double brandLogoOpacity = 0.15,
    Key? key,
  }) {
    return Sidebar(
      key: key,
      appTitle: appTitle,
      items: items,
      logoIcon: logoIcon,
      showHeader: showHeader,
      customHeader: customHeader,
      primaryColor: primaryColor,
      secondaryColor: secondaryColor,
      theme: theme,
      selectedItemColor: selectedItemColor,
      selectedIconColor: selectedIconColor,
      unselectedIconColor: unselectedIconColor,
      selectedTextColor: selectedTextColor,
      unselectedTextColor: unselectedTextColor,
      initiallyExpanded: initiallyExpanded,
      onExpandedChanged: onExpandedChanged,
      backgroundColorLight: backgroundColorLight,
      backgroundColorDark: backgroundColorDark,
      footer: footer,
      pages: pages,
      userName: userName,
      userSubtitle: userSubtitle,
      userImageUrl: userImageUrl,
      userAvatar: userAvatar,
      showLogoutButton: showLogoutButton,
      onLogout: onLogout,
      logoutText: logoutText,
      showBrandBackground: showBrandBackground,
      brandLogoLight: brandLogoLight,
      brandLogoDark: brandLogoDark,
      brandLogoOpacity: brandLogoOpacity,
    );
  }
}

class VerticalTabBarState extends State<VerticalTabBar> {
  late int _internalIndex;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int _hoveredIndex = -1;

  @override
  void initState() {
    super.initState();
    _internalIndex = widget.initialIndex;
  }

  int get _maxIndex {
    final len = widget.drawerListTiles.length < widget.pages.length
        ? widget.drawerListTiles.length
        : widget.pages.length;
    return len - 1;
  }

  int get _effectiveSelectedIndex {
    final max = _maxIndex;
    if (max < 0) return 0;
    final external = widget.selectedIndex;
    final raw = external ?? _internalIndex;
    if (raw < 0) return 0;
    if (raw > max) return max;
    return raw;
  }

  bool get _hasValidContent =>
      widget.drawerListTiles.isNotEmpty &&
      widget.pages.isNotEmpty &&
      widget.drawerListTiles.length == widget.pages.length;

  // ── Theme-aware fallbacks ───────────────────────────────────────────────
  // Explicit widget/theme values win; otherwise follow the ambient
  // MaterialApp theme so light/dark mode is respected.

  bool get _isDark => Theme.of(context).brightness == Brightness.dark;

  /// Background behind the tab bar / drawer / scaffold.
  Color get _resolvedBackgroundColor =>
      widget.theme?.backgroundColor ??
      widget.backgroundColor ??
      (Theme.of(context).useMaterial3
          ? Theme.of(context).colorScheme.surfaceContainer
          : Theme.of(context).scaffoldBackgroundColor);

  /// Selected tab decoration.
  BoxDecoration get _resolvedSelectedDecoration =>
      widget.theme?.selectedTabDecoration ??
      BoxDecoration(
        color: widget.tabColor ??
            (_isDark
                ? Theme.of(context).colorScheme.primaryContainer
                : const Color.fromARGB(255, 156, 202, 224)),
      );

  /// Unselected tab decoration.
  BoxDecoration get _resolvedUnselectedDecoration =>
      widget.theme?.unselectedTabDecoration ??
      BoxDecoration(color: widget.colorMenu ?? Colors.transparent);

  /// Selected tab text/icon color.
  Color get _resolvedSelectedMenuColor =>
      widget.theme?.selectedIconColor ??
      widget.colorSelectedMenu ??
      (_isDark
          ? Theme.of(context).colorScheme.onSurface
          : Colors.black);

  /// Indicator color.
  Color get _resolvedIndicatorColor =>
      widget.theme?.indicatorColor ??
      (_isDark ? Theme.of(context).colorScheme.primary : Colors.blueAccent);

  bool _useDrawerMode(double width) =>
      widget.enableDrawerMode && (width < widget.tabletBreakpoint);

  void _onTabSelected(int index, {bool closeDrawer = false}) {
    final max = _maxIndex;
    if (max < 0) return;
    final nextIndex = index < 0 ? 0 : (index > max ? max : index);

    // Check if the target tab is an action button
    if (widget.drawerListTiles[nextIndex].isAction) {
      widget.drawerListTiles[nextIndex].onTap?.call();
      if (closeDrawer && _scaffoldKey.currentState?.isDrawerOpen == true) {
        Navigator.of(context).pop();
      }
      return;
    }

    if (_effectiveSelectedIndex == nextIndex) return;

    if (widget.selectedIndex == null) {
      setState(() {
        _internalIndex = nextIndex;
      });
    }

    widget.onTabChanged?.call(nextIndex);
    widget.drawerListTiles[nextIndex].onTap?.call();

    if (closeDrawer && _scaffoldKey.currentState?.isDrawerOpen == true) {
      Navigator.of(context).pop();
    }
  }

  /// Get icon color based on selection state
  /// When selected: always use selectedIconColor (colorSelectedMenu)
  /// When unselected: use custom icon color with reduced opacity
  Color _getIconColor({
    required bool isSelected,
    required Color? selectedIconColor,
    required Color? unselectedIconColor,
    required Color? iconColor,
  }) {
    if (isSelected) {
      // When selected, always use selectedIconColor (colorSelectedMenu)
      return selectedIconColor ?? Colors.black;
    } else {
      // When unselected, use unselectedIconColor if set
      if (unselectedIconColor != null) {
        return unselectedIconColor;
      }
      // If icon has custom color, reduce opacity
      if (iconColor != null) {
        return iconColor.withValues(alpha: 0.6);
      }
      // Default unselected color follows the ambient theme
      return _isDark ? Colors.white70 : Colors.black54;
    }
  }

  /// Merge custom text style with base style
  /// When selected: always use baseStyle's color (colorSelectedMenu)
  /// When unselected: use customStyle's color with reduced opacity
  TextStyle _mergeTextStyle({
    required TextStyle baseStyle,
    TextStyle? customStyle,
    required bool isSelected,
  }) {
    if (customStyle == null) return baseStyle;

    // When selected, always use baseStyle's color (colorSelectedMenu)
    if (isSelected) {
      return customStyle.copyWith(color: baseStyle.color);
    }

    // When unselected, use custom color with reduced opacity
    if (customStyle.color != null) {
      return customStyle.copyWith(
        color: customStyle.color!.withValues(alpha: 0.6),
      );
    }

    // If no custom color, use base style's color
    return customStyle.copyWith(color: baseStyle.color);
  }

  Widget _buildTabContent(
    bool isSelected,
    DrawerListTile tabItem,
    Duration animationDuration,
    Curve animationCurve,
    BoxDecoration selectedDecoration,
    BoxDecoration unselectedDecoration,
    EdgeInsets tabPadding,
    Color? selectedIconColor,
    Color? unselectedIconColor,
    double iconSize,
    double iconTextSpacing,
    TextStyle selectedTextStyle,
    TextStyle unselectedTextStyle,
    VerticalTabBarTheme? effectiveTheme,
    bool isHovered,
  ) {
    final iconWidget = _buildIconWithOptionalBadge(
      isSelected: isSelected,
      tabItem: tabItem,
      animationDuration: animationDuration,
      selectedIconColor: selectedIconColor,
      unselectedIconColor: unselectedIconColor,
      iconSize: iconSize,
    );

    return AnimatedContainer(
      duration: animationDuration,
      curve: animationCurve,
      height: widget.height,
      decoration: isSelected ? selectedDecoration : unselectedDecoration,
      child: Padding(
        padding: tabPadding,
        child: Row(
          children: [
            iconWidget,
            SizedBox(width: iconTextSpacing),
            // Title with marquee support
            Expanded(
              child: AnimatedDefaultTextStyle(
                duration: animationDuration,
                curve: animationCurve,
                style: _mergeTextStyle(
                  baseStyle:
                      isSelected ? selectedTextStyle : unselectedTextStyle,
                  customStyle: tabItem.textStyle,
                  isSelected: isSelected,
                ),
                child: MarqueeText(
                  text: tabItem.title,
                  isHovered: isHovered,
                  isSelected: isSelected,
                  style: _mergeTextStyle(
                    baseStyle:
                        isSelected ? selectedTextStyle : unselectedTextStyle,
                    customStyle: tabItem.textStyle,
                    isSelected: isSelected,
                  ),
                ),
              ),
            ),
            if (tabItem.trailing != null) ...[
              SizedBox(width: iconTextSpacing),
              tabItem.trailing!,
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildIconWithOptionalBadge({
    required bool isSelected,
    required DrawerListTile tabItem,
    required Duration animationDuration,
    required Color? selectedIconColor,
    required Color? unselectedIconColor,
    required double iconSize,
  }) {
    Widget icon = AnimatedOpacity(
      opacity: 1.0,
      duration: animationDuration,
      child: IconTheme(
        data: IconThemeData(
          color: _getIconColor(
            isSelected: isSelected,
            selectedIconColor: selectedIconColor,
            unselectedIconColor: unselectedIconColor,
            iconColor: tabItem.icon.color,
          ),
          size: iconSize,
        ),
        child: Icon(
          tabItem.icon.icon,
          color: null,
        ),
      ),
    );

    // Resolve badge: badgeBuilder takes priority over static badge
    final resolvedBadge = tabItem.badgeBuilder?.call(context) ?? tabItem.badge;

    if (resolvedBadge == null) return icon;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        icon,
        PositionedDirectional(
          top: -6,
          end: -6,
          child: resolvedBadge,
        ),
      ],
    );
  }

  Widget _buildTabItem(int index, {bool isInDrawer = false}) {
    final currentIndex = _effectiveSelectedIndex;
    final isSelected = currentIndex == index;
    final tabItem = widget.drawerListTiles[index];
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final isHovered = _hoveredIndex == index;

    // Get theme values or fall back to widget properties
    final effectiveTheme = widget.theme;
    final animationDuration =
        effectiveTheme?.animationDuration ?? const Duration(milliseconds: 300);
    final animationCurve = effectiveTheme?.animationCurve ?? Curves.easeInOut;

    final selectedDecorationBase = _resolvedSelectedDecoration;
    final unselectedDecorationBase = _resolvedUnselectedDecoration;

    final tabBorderRadius = effectiveTheme?.tabBorderRadius;
    final selectedDecoration = tabBorderRadius == null
        ? selectedDecorationBase
        : selectedDecorationBase.copyWith(borderRadius: tabBorderRadius);
    final unselectedDecoration = tabBorderRadius == null
        ? unselectedDecorationBase
        : unselectedDecorationBase.copyWith(borderRadius: tabBorderRadius);

    final indicatorColor = _resolvedIndicatorColor;
    final indicatorWidth =
        effectiveTheme?.indicatorWidth ?? widget.widthAnimatedBox ?? 5;
    final indicatorHeight =
        effectiveTheme?.indicatorHeight ?? widget.heightAnimatedBox ?? 50;

    final iconTextSpacing = effectiveTheme?.iconTextSpacing ?? 12.0;
    final tabPadding = effectiveTheme?.tabPadding ??
        EdgeInsets.symmetric(
          horizontal: widget.horizontalPadding,
          vertical: widget.verticalPadding,
        );
    final listTilePadding = effectiveTheme?.listTilePadding ?? EdgeInsets.zero;

    final selectedIconColor =
        effectiveTheme?.selectedIconColor ?? _resolvedSelectedMenuColor;
    final unselectedIconColor = effectiveTheme?.unselectedIconColor;
    final iconSize = effectiveTheme?.iconSize ?? 24.0;

    final selectedTextStyle = effectiveTheme?.selectedTextStyle ??
        TextStyle(
          color: _resolvedSelectedMenuColor,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        );
    final unselectedTextStyle = effectiveTheme?.unselectedTextStyle ??
        TextStyle(
          color: _isDark ? Colors.white70 : Colors.black54,
          fontSize: 14,
          fontWeight: FontWeight.normal,
        );

    final indicator = AnimatedContainer(
      duration: animationDuration,
      curve: animationCurve,
      height: isSelected ? indicatorHeight : 0,
      width: indicatorWidth,
      decoration: BoxDecoration(
        color: indicatorColor,
        borderRadius: BorderRadius.only(
          topRight: isRtl ? Radius.zero : Radius.circular(indicatorWidth / 2),
          bottomRight:
              isRtl ? Radius.zero : Radius.circular(indicatorWidth / 2),
          topLeft: isRtl ? Radius.circular(indicatorWidth / 2) : Radius.zero,
          bottomLeft: isRtl ? Radius.circular(indicatorWidth / 2) : Radius.zero,
        ),
        boxShadow: isSelected && (effectiveTheme?.enableIndicatorShadow ?? true)
            ? [
                BoxShadow(
                  color: indicatorColor.withValues(alpha: 0.4),
                  blurRadius: 8,
                  offset: Offset(isRtl ? -2 : 2, 0),
                ),
              ]
            : null,
      ),
    );

    final defaultContent = widget.tabBuilder != null
        ? AnimatedContainer(
            duration: animationDuration,
            curve: animationCurve,
            height: widget.height,
            decoration: isSelected ? selectedDecoration : unselectedDecoration,
            child: Padding(
              padding: tabPadding,
              child: widget.tabBuilder!(
                context,
                index,
                isSelected,
                tabItem,
                isInDrawer,
              ),
            ),
          )
        : _buildTabContent(
            isSelected,
            tabItem,
            animationDuration,
            animationCurve,
            selectedDecoration,
            unselectedDecoration,
            tabPadding,
            selectedIconColor,
            unselectedIconColor,
            iconSize,
            iconTextSpacing,
            selectedTextStyle,
            unselectedTextStyle,
            effectiveTheme,
            isHovered,
          );

    final content = (effectiveTheme?.enableScaleAnimation ?? true)
        ? AnimatedScale(
            scale: isSelected ? 1.0 : 0.98,
            duration: animationDuration,
            curve: animationCurve,
            child: defaultContent,
          )
        : defaultContent;

    final selectedElevation = effectiveTheme?.selectedTabElevation;

    final decoratedContent = selectedElevation != null && isSelected
        ? Material(
            color: Colors.transparent,
            elevation: selectedElevation,
            borderRadius: tabBorderRadius,
            child: content,
          )
        : content;

    final rowChildren = isRtl
        ? <Widget>[Expanded(child: decoratedContent), indicator]
        : <Widget>[indicator, Expanded(child: decoratedContent)];

    return InkWell(
      onTap: () => _onTabSelected(index, closeDrawer: isInDrawer),
      onHover: (value) {
        setState(() {
          _hoveredIndex = value ? index : -1;
        });
      },
      splashColor: indicatorColor.withValues(alpha: 0.2),
      highlightColor: indicatorColor.withValues(alpha: 0.1),
      child: Padding(
        padding: listTilePadding,
        child: Row(children: rowChildren),
      ),
    );
  }

  Widget _buildTabList({bool isInDrawer = false, bool shrinkWrap = false}) {
    return ListView.separated(
      padding: EdgeInsets.zero,
      shrinkWrap: shrinkWrap,
      physics: shrinkWrap ? const NeverScrollableScrollPhysics() : null,
      itemCount: widget.drawerListTiles.length,
      separatorBuilder: (context, index) {
        if (!widget.showTabDivider) {
          return const SizedBox.shrink();
        }
        return Divider(
          height: 1,
          thickness: 1,
          color: widget.tabDividerColor ??
              widget.theme?.tabDividerColor ??
              Colors.grey.shade300,
        );
      },
      itemBuilder: (context, index) {
        return _buildTabItem(index, isInDrawer: isInDrawer);
      },
    );
  }

  Widget _buildSidebar() {
    return Container(
      key: const ValueKey('sidebar'),
      width: widget.widthTabBar,
      decoration: BoxDecoration(
        color: _resolvedBackgroundColor,
        border: widget.showDivider
            ? Border(
                right: BorderSide(
                  color: widget.dividerColor ??
                      widget.theme?.dividerColor ??
                      Colors.grey.shade300,
                  width: 1,
                ),
              )
            : null,
      ),
      child: Column(
        children: [
          if (widget.sidebarHeader != null) widget.sidebarHeader!,
          Expanded(child: _buildTabList()),
          if (widget.sidebarFooter != null) widget.sidebarFooter!,
        ],
      ),
    );
  }

  Widget _buildDrawer() {
    final header = widget.drawerHeader ??
        (widget.appBarTitle != null
            ? Padding(
                padding: const EdgeInsets.all(16.0),
                child: DefaultTextStyle(
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: _isDark ? Colors.white : Colors.black87,
                  ),
                  child: widget.appBarTitle!,
                ),
              )
            : null);

    return Drawer(
      width: widget.drawerWidth,
      backgroundColor: _resolvedBackgroundColor,
      child: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Very short drawers (small phones, keyboard open): scrolling the
            // whole content avoids a Column overflow when the header/footer
            // are taller than the available height.
            final isShort = constraints.maxHeight < 400 &&
                (header != null || widget.drawerFooter != null);
            if (!isShort) {
              return Column(
                children: [
                  if (header != null) ...[
                    header,
                    const Divider(),
                  ],
                  Expanded(child: _buildTabList(isInDrawer: true)),
                  if (widget.drawerFooter != null) widget.drawerFooter!,
                ],
              );
            }
            return SingleChildScrollView(
              child: Column(
                children: [
                  if (header != null) ...[
                    header,
                    const Divider(),
                  ],
                  _buildTabList(isInDrawer: true, shrinkWrap: true),
                  if (widget.drawerFooter != null) widget.drawerFooter!,
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    if (widget.customAppBar != null) {
      return widget.customAppBar!;
    }

    final currentIndex = _effectiveSelectedIndex;
    final titleText = widget.drawerListTiles.isNotEmpty &&
            currentIndex >= 0 &&
            currentIndex < widget.drawerListTiles.length
        ? widget.drawerListTiles[currentIndex].title
        : '';

    return AppBar(
      title: widget.appBarTitle ?? Text(titleText),
      leading: widget.showMenuButton
          ? IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {
                _scaffoldKey.currentState?.openDrawer();
              },
            )
          : null,
      actions: widget.appBarActions,
      elevation: 2,
    );
  }

  Widget _buildEmptyState() {
    return widget.emptyState ??
        const Center(
          child: Text('No tabs to display'),
        );
  }

  Widget _buildPages() {
    final currentIndex = _effectiveSelectedIndex;
    final animationDuration =
        widget.theme?.animationDuration ?? const Duration(milliseconds: 300);
    final animationCurve =
        widget.theme?.animationCurve ?? Curves.easeInOutCubic;
    final enableFade = widget.theme?.enableFadeAnimation ?? true;
    final enableSlide = widget.theme?.enableSlideAnimation ?? true;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    if (!widget.keepAlivePages) {
      return AnimatedSwitcher(
        duration: animationDuration,
        switchInCurve: animationCurve,
        switchOutCurve: Curves.easeIn,
        // صفحه ورودی روی صفحه خروجی قرار می‌گیرد — جلوگیری از flash سفید
        layoutBuilder: (currentChild, previousChildren) {
          return Stack(
            alignment: Alignment.topLeft,
            fit: StackFit.expand,
            children: [
              ...previousChildren,
              if (currentChild != null) currentChild,
            ],
          );
        },
        transitionBuilder: (Widget child, Animation<double> animation) {
          // تشخیص اینکه این صفحه وارد می‌شود یا خارج
          final isEntering = child.key == ValueKey<int>(currentIndex);

          Widget result = child;

          if (enableSlide && isEntering) {
            // فقط صفحه ورودی slide می‌خورد
            final beginDx = isRtl ? -0.015 : 0.015;
            result = SlideTransition(
              position: Tween<Offset>(
                begin: Offset(beginDx, 0),
                end: Offset.zero,
              ).animate(
                CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeOutCubic,
                ),
              ),
              child: result,
            );
          }

          if (enableFade) {
            if (isEntering) {
              // صفحه ورودی: fade از 0 به 1
              result = FadeTransition(
                opacity: CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeOut,
                ),
                child: result,
              );
            } else {
              // صفحه خروجی: سریع‌تر محو می‌شود تا flash سفید نداشته باشیم
              result = FadeTransition(
                opacity: Tween<double>(begin: 0.0, end: 1.0).animate(
                  CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeIn,
                  ),
                ),
                child: result,
              );
            }
          }

          return result;
        },
        child: KeyedSubtree(
          key: ValueKey<int>(currentIndex),
          child: widget.pages[currentIndex],
        ),
      );
    }

    // keepAlivePages: true — همه صفحات در Stack نگه داشته می‌شوند
    final children = List<Widget>.generate(widget.pages.length, (i) {
      final active = i == currentIndex;
      Widget page = KeyedSubtree(
        key: PageStorageKey<String>('vtb_page_$i'),
        child: widget.pages[i],
      );

      if (enableSlide) {
        final beginDx = isRtl ? -0.015 : 0.015;
        page = AnimatedSlide(
          offset: active ? Offset.zero : Offset(beginDx, 0),
          duration: animationDuration,
          curve: Curves.easeOutCubic,
          child: page,
        );
      }

      if (enableFade) {
        page = AnimatedOpacity(
          opacity: active ? 1.0 : 0.0,
          duration: animationDuration,
          curve: Curves.easeInOut,
          child: page,
        );
      }

      return Positioned.fill(
        child: IgnorePointer(
          ignoring: !active,
          child: TickerMode(enabled: active, child: page),
        ),
      );
    });

    return Stack(children: children);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final useDrawer = _useDrawerMode(width);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    if (!_hasValidContent) {
      return Scaffold(
        key: _scaffoldKey,
        backgroundColor:
            _resolvedBackgroundColor,
        body: SafeArea(child: _buildEmptyState()),
      );
    }

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: _resolvedBackgroundColor,
      appBar: useDrawer ? _buildAppBar() : null,
      drawer: useDrawer ? _buildDrawer() : null,
      body: SafeArea(
        child: Row(
          children: [
            // Animated sidebar with smooth transition
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              switchInCurve: Curves.easeInOutCubic,
              switchOutCurve: Curves.easeInOutCubic,
              transitionBuilder: (Widget child, Animation<double> animation) {
                return SlideTransition(
                  position: Tween<Offset>(
                    begin: Offset(isRtl ? 1.0 : -1.0, 0.0),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ),
                  ),
                  child: FadeTransition(opacity: animation, child: child),
                );
              },
              child: !useDrawer
                  ? _buildSidebar()
                  : const SizedBox.shrink(key: ValueKey('empty')),
            ),
            // Main content area with animated transitions
            Expanded(
              child: _buildPages(),
            ),
          ],
        ),
      ),
    );
  }
}
