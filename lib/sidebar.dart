import 'package:material_ui/material_ui.dart';

import 'src/sidebar_item.dart';
import 'src/widgets/marquee_text.dart';
import 'vertical_tab_bar_theme.dart';

/// A reusable and dynamic sidebar widget for Flutter applications.
class Sidebar extends StatefulWidget {
  /// Application title displayed in the sidebar header.
  ///
  /// Accepts any widget — typically a [Text] with custom style:
  /// ```dart
  /// appTitle: Text('My App', style: TextStyle(color: Colors.white, fontSize: 18))
  /// appTitle: Text('My App')   // uses sidebar's default title style
  /// ```
  final Widget? appTitle;

  /// Icon for the application logo.
  final Widget? logoIcon;

  /// Show header section (logo and title)
  final bool showHeader;

  /// Custom header widget (overrides appTitle and logoIcon)
  final Widget? customHeader;

  /// Show brand logo in background
  final bool showBrandBackground;

  /// Brand logo path for light mode
  final String? brandLogoLight;

  /// Brand logo path for dark mode
  final String? brandLogoDark;

  /// Brand logo opacity (0.0 to 1.0)
  final double brandLogoOpacity;

  /// List of navigation items to display in the sidebar.
  final List<SidebarItem> items;

  /// Primary color used for the logo gradient and selected item highlight.
  final Color primaryColor;

  /// Secondary color for the logo gradient (optional).
  final Color? secondaryColor;

  /// Shared styling for selected and unselected sidebar items.
  final VerticalTabBarTheme? theme;

  /// Initial state of the sidebar (expanded or collapsed).
  final bool initiallyExpanded;

  /// Callback for when the sidebar's expanded state changes.
  final ValueChanged<bool>? onExpandedChanged;

  /// Background color for the sidebar in light mode (optional).
  final Color? backgroundColorLight;

  /// Background color for the sidebar in dark mode (optional).
  final Color? backgroundColorDark;

  /// Optional footer widget to display at the bottom of the sidebar.
  final Widget? footer;

  /// User profile name for footer section
  final String? userName;

  /// User profile subtitle (e.g., role, department)
  final String? userSubtitle;

  /// User profile image URL
  final String? userImageUrl;

  /// Custom avatar widget for user profile
  final Widget? userAvatar;

  /// Show logout button in footer
  final bool showLogoutButton;

  /// Callback when logout button is pressed
  final VoidCallback? onLogout;

  /// Logout button text
  final String logoutText;

  /// Global: background color of a selected item.
  /// Overrides the default (primaryColor with low opacity).
  /// Per-item [SidebarItem.selectedColor] takes priority over this.
  final Color? selectedItemColor;

  /// Global: icon color when an item is selected.
  /// Per-item [SidebarItem.selectedIconColor] takes priority over this.
  /// Falls back to [primaryColor].
  final Color? selectedIconColor;

  /// Global: icon color when an item is unselected.
  /// Per-item [SidebarItem.unselectedIconColor] takes priority over this.
  /// Falls back to textSecondary (grey).
  final Color? unselectedIconColor;

  /// Global: text color when an item is selected.
  /// Per-item [SidebarItem.selectedTextColor] takes priority over this.
  /// Falls back to [primaryColor].
  final Color? selectedTextColor;

  /// Global: text color when an item is unselected.
  /// Per-item [SidebarItem.unselectedTextColor] takes priority over this.
  /// Falls back to textPrimary.
  final Color? unselectedTextColor;

  /// Pages to display next to the sidebar
  final List<Widget>? pages;

  const Sidebar({
    super.key,
    this.appTitle,
    required this.items,
    this.logoIcon,
    this.showHeader = true,
    this.customHeader,
    this.primaryColor = const Color(0xFF0078D4),
    this.secondaryColor,
    this.theme,
    this.selectedItemColor,
    this.selectedIconColor,
    this.unselectedIconColor,
    this.selectedTextColor,
    this.unselectedTextColor,
    this.initiallyExpanded = true,
    this.onExpandedChanged,
    this.backgroundColorLight,
    this.backgroundColorDark,
    this.footer,
    this.userName,
    this.userSubtitle,
    this.userImageUrl,
    this.userAvatar,
    this.showLogoutButton = false,
    this.onLogout,
    this.logoutText = 'خروج از سیستم',
    this.showBrandBackground = false,
    this.brandLogoLight,
    this.brandLogoDark,
    this.brandLogoOpacity = 0.15,
    this.pages,
  });

  @override
  State<Sidebar> createState() => _SidebarState();
}

class _SidebarState extends State<Sidebar> {
  late bool _isExpanded;
  late int _internalIndex;
  int _hoveredIndex = -1;

  int get _maxIndex {
    final len =
        (widget.items.length < (widget.pages?.length ?? widget.items.length))
        ? widget.items.length
        : (widget.pages?.length ?? widget.items.length);
    return len - 1;
  }

  int get _effectiveSelectedIndex {
    final max = _maxIndex;
    if (max < 0) return 0;
    final selectedFromItems = widget.items.indexWhere(
      (e) => e.isSelected == true,
    );
    final raw = selectedFromItems >= 0 ? selectedFromItems : _internalIndex;
    if (raw < 0) return 0;
    if (raw > max) return max;
    return raw;
  }

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.initiallyExpanded;
    final selectedFromItems = widget.items.indexWhere(
      (e) => e.isSelected == true,
    );
    _internalIndex = selectedFromItems >= 0 ? selectedFromItems : 0;
  }

  void _toggleSidebar() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
    widget.onExpandedChanged?.call(_isExpanded);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final theme = Theme.of(context);

    // Default colors
    final bgColor = isDark
        ? (widget.backgroundColorDark ??
              widget.theme?.backgroundColor ??
              const Color(0xFF202020))
        : (widget.backgroundColorLight ??
              widget.theme?.backgroundColor ??
              const Color(0xFFF3F3F3));

    final borderColor = isDark
        ? widget.theme?.dividerColor ?? const Color(0xFF2D2D2D)
        : widget.theme?.dividerColor ?? const Color(0xFFE5E5E5);

    final textPrimary = isDark ? Colors.white : Colors.black87;
    final textSecondary = isDark ? Colors.white70 : Colors.black54;

    Widget buildPanel(
      BuildContext context, {
      required bool shrinkFooter,
    }) => AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
      width: _isExpanded ? 220 : 72,
      decoration: BoxDecoration(
        color: bgColor,
        border: Border(right: BorderSide(color: borderColor, width: 1)),
      ),
      child: Column(
        children: [
          // Header
          if (widget.showHeader)
            widget.customHeader ??
                _buildHeader(context, isDark, textPrimary, theme),

          const SizedBox(height: 8),

          // Navigation Items with Brand Background
          Expanded(
            child: Stack(
              children: [
                // Brand Background (Fixed near footer)
                if (widget.showBrandBackground)
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 20, // Near footer
                    child: Center(
                      child: Opacity(
                        opacity: widget.brandLogoOpacity,
                        child: SizedBox(
                          width: _isExpanded ? 140 : 50,
                          height: _isExpanded ? 140 : 50,
                          child: Image.asset(
                            isDark
                                ? (widget.brandLogoDark ??
                                      'assets/brand/creator_logo_dark.png')
                                : (widget.brandLogoLight ??
                                      'assets/brand/creator_logo.png'),
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                              if (const bool.fromEnvironment(
                                    'dart.vm.product',
                                  ) ==
                                  false) {
                                debugPrint('Brand logo error: $error');
                              }
                              return const SizedBox.shrink();
                            },
                          ),
                        ),
                      ),
                    ),
                  ),

                // Scrollable Items
                ListView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  itemCount: widget.items.length,
                  itemBuilder: (context, index) {
                    final item = _buildNavItem(
                      context,
                      widget.items[index],
                      isDark,
                      textPrimary,
                      textSecondary,
                      theme,
                      index,
                    );
                    final dividerColor = widget.theme?.tabDividerColor;
                    if (dividerColor == null ||
                        index == widget.items.length - 1) {
                      return item;
                    }
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        item,
                        Divider(height: 1, thickness: 1, color: dividerColor),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),

          // Footer Section — kept inside a scroll view so the panel never
          // overflows when the available height is small (mobile/keyboard).
          if (widget.footer != null)
            if (shrinkFooter)
              _ShrinkableSection(child: widget.footer!)
            else
              widget.footer!
          else if (widget.userName != null || widget.showLogoutButton)
            if (shrinkFooter)
              _ShrinkableSection(
                child: _buildFooter(context, isDark, textPrimary, borderColor),
              )
            else
              _buildFooter(context, isDark, textPrimary, borderColor),

          // Toggle Button
          _buildToggleButton(context, isDark, textSecondary),
        ],
      ),
    );

    final panel = LayoutBuilder(
      builder: (context, constraints) {
        // Very short viewports: let the whole panel scroll instead of
        // overflowing (header + list + footer + toggle no longer fit).
        final isShort =
            constraints.hasBoundedHeight && constraints.maxHeight < 320;
        if (!isShort) {
          return buildPanel(context, shrinkFooter: false);
        }
        return SingleChildScrollView(
          child: SizedBox(
            height: constraints.maxHeight,
            child: buildPanel(context, shrinkFooter: true),
          ),
        );
      },
    );
    if (widget.pages == null || widget.pages!.isEmpty) {
      return panel;
    }
    return Row(
      children: [
        panel,
        Expanded(child: _buildPages()),
      ],
    );
  }

  Widget _buildPages() {
    final currentIndex = _effectiveSelectedIndex;
    final pages = widget.pages!;
    final tabTheme = widget.theme;
    final animationDuration =
        tabTheme?.animationDuration ?? const Duration(milliseconds: 220);
    final animationCurve = tabTheme?.animationCurve;
    final enableFadeAnimation = tabTheme?.enableFadeAnimation ?? true;
    final enableSlideAnimation = tabTheme?.enableSlideAnimation ?? true;

    return AnimatedSwitcher(
      duration: animationDuration,
      switchInCurve: animationCurve ?? Curves.easeOutCubic,
      switchOutCurve: animationCurve ?? Curves.easeIn,
      // صفحه ورودی بالای صفحه خروجی — جلوگیری از flash سفید
      layoutBuilder: (currentChild, previousChildren) {
        return Stack(
          alignment: Alignment.topLeft,
          fit: StackFit.expand,
          children: [...previousChildren, ?currentChild],
        );
      },
      transitionBuilder: (Widget child, Animation<double> animation) {
        final isEntering = child.key == ValueKey<int>(currentIndex);

        Widget result = child;

        if (isEntering && enableSlideAnimation) {
          // صفحه ورودی: slide خفیف + fade-in
          result = SlideTransition(
            position:
                Tween<Offset>(
                  begin: const Offset(0.015, 0),
                  end: Offset.zero,
                ).animate(
                  CurvedAnimation(
                    parent: animation,
                    curve: animationCurve ?? Curves.easeOutCubic,
                  ),
                ),
            child: result,
          );
        }

        if (isEntering && enableFadeAnimation) {
          result = FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: animationCurve ?? Curves.easeOut,
            ),
            child: result,
          );
        } else if (!isEntering && enableFadeAnimation) {
          // صفحه خروجی: فقط fade-out سریع
          result = FadeTransition(
            opacity: Tween<double>(begin: 0.0, end: 1.0).animate(
              CurvedAnimation(
                parent: animation,
                curve: animationCurve ?? Curves.easeIn,
              ),
            ),
            child: result,
          );
        }

        return result;
      },
      child: KeyedSubtree(
        key: ValueKey<int>(currentIndex),
        child: pages[currentIndex],
      ),
    );
  }

  /// Wraps an icon with an optional badge (static or dynamic).
  /// badgeBuilder takes priority over badge.
  Widget _buildIconWithBadge(
    BuildContext context,
    SidebarItem item, {
    required IconData iconData,
    required Color iconColor,
    required double iconSize,
  }) {
    final icon = Icon(iconData, size: iconSize, color: iconColor);

    final resolvedBadge = item.badgeBuilder?.call(context) ?? item.badge;

    if (resolvedBadge == null) return icon;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        icon,
        PositionedDirectional(top: -6, end: -6, child: resolvedBadge),
      ],
    );
  }

  Widget _buildHeader(
    BuildContext context,
    bool isDark,
    Color textColor,
    ThemeData theme,
  ) {
    final borderColor = isDark
        ? const Color(0xFF2D2D2D)
        : const Color(0xFFE5E5E5);

    return Container(
      height: 64,
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: borderColor, width: 1)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final showText = constraints.maxWidth > 100;
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: showText ? 16 : 0),
            child: Row(
              mainAxisAlignment: showText
                  ? MainAxisAlignment.start
                  : MainAxisAlignment.center,
              children: [
                // Logo
                if (widget.logoIcon != null)
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          widget.primaryColor,
                          widget.secondaryColor ?? widget.primaryColor,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: widget.logoIcon,
                  ),

                // App Name
                if (showText && widget.appTitle != null) ...[
                  const SizedBox(width: 12),
                  Expanded(
                    child: DefaultTextStyle.merge(
                      style: theme.textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.bold,
                        color: textColor,
                        fontSize: 20,
                        overflow: TextOverflow.ellipsis,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      child: widget.appTitle!,
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context,
    SidebarItem item,
    bool isDark,
    Color textPrimary,
    Color textSecondary,
    ThemeData theme,
    int index,
  ) {
    final itemTheme = widget.theme;
    final hoverColor = isDark
        ? Colors.white.withValues(alpha: 0.05)
        : widget.primaryColor.withValues(alpha: 0.08);

    final isSelected =
        item.enabled &&
        ((widget.pages != null && (widget.pages!.isNotEmpty))
            ? index == _effectiveSelectedIndex
            : item.isSelected);
    final isHovered = _hoveredIndex == index;
    final borderRadius = itemTheme?.tabBorderRadius ?? BorderRadius.circular(8);
    final selectedColorOverride =
        item.selectedColor ?? widget.selectedItemColor;

    final selectedDecoration = selectedColorOverride != null
        ? BoxDecoration(
            color: selectedColorOverride,
            borderRadius: borderRadius,
          )
        : itemTheme?.selectedTabDecoration ??
              BoxDecoration(
                color: isDark
                    ? widget.primaryColor.withValues(alpha: 0.20)
                    : widget.primaryColor.withValues(alpha: 0.12),
              );
    final unselectedDecoration =
        itemTheme?.unselectedTabDecoration ??
        const BoxDecoration(color: Colors.transparent);

    BoxDecoration resolveDecoration(BoxDecoration decoration) {
      if (decoration.shape == BoxShape.circle) return decoration;
      return decoration.copyWith(
        borderRadius:
            itemTheme?.tabBorderRadius ??
            decoration.borderRadius ??
            BorderRadius.circular(8),
      );
    }

    final resolvedSelectedDecoration = resolveDecoration(selectedDecoration);
    final resolvedUnselectedDecoration = resolveDecoration(
      unselectedDecoration,
    );

    final selectedThemeTextStyle = itemTheme?.selectedTextStyle;
    final unselectedThemeTextStyle = itemTheme?.unselectedTextStyle;
    final selectedTextColor =
        item.selectedTextColor ??
        widget.selectedTextColor ??
        selectedThemeTextStyle?.color ??
        widget.primaryColor;
    final unselectedTextColor = item.enabled
        ? item.unselectedTextColor ??
              widget.unselectedTextColor ??
              unselectedThemeTextStyle?.color ??
              textPrimary
        : (unselectedThemeTextStyle?.color ?? textPrimary).withValues(
            alpha: 0.38,
          );
    final selectedTextStyle =
        (selectedThemeTextStyle ??
                theme.textTheme.bodyMedium ??
                const TextStyle())
            .copyWith(
              color: selectedTextColor,
              fontWeight: selectedThemeTextStyle?.fontWeight ?? FontWeight.w600,
            );
    final unselectedTextStyle =
        (unselectedThemeTextStyle ??
                theme.textTheme.bodyMedium ??
                const TextStyle())
            .copyWith(
              color: unselectedTextColor,
              fontWeight:
                  unselectedThemeTextStyle?.fontWeight ?? FontWeight.normal,
            );

    final selectedIconColor =
        item.selectedIconColor ??
        widget.selectedIconColor ??
        itemTheme?.selectedIconColor ??
        widget.primaryColor;
    final unselectedIconColor = item.enabled
        ? item.unselectedIconColor ??
              widget.unselectedIconColor ??
              itemTheme?.unselectedIconColor ??
              textSecondary
        : textSecondary.withValues(alpha: 0.38);
    final iconSize = itemTheme?.iconSize ?? 22;
    final iconTextSpacing = itemTheme?.iconTextSpacing ?? 12;
    final itemPadding =
        itemTheme?.tabPadding ??
        EdgeInsets.symmetric(horizontal: _isExpanded ? 12 : 0, vertical: 12);
    final animationDuration =
        itemTheme?.animationDuration ?? const Duration(milliseconds: 150);
    final animationCurve = itemTheme?.animationCurve ?? Curves.linear;

    final itemContent = AnimatedContainer(
      duration: animationDuration,
      curve: animationCurve,
      padding: itemPadding,
      decoration: isSelected
          ? resolvedSelectedDecoration
          : resolvedUnselectedDecoration,
      child: _buildNavItemContent(
        context,
        item,
        isSelected,
        isHovered,
        selectedIconColor,
        unselectedIconColor,
        iconSize,
        iconTextSpacing,
        selectedTextStyle,
        unselectedTextStyle,
      ),
    );
    final animatedItemContent = itemTheme?.enableScaleAnimation == true
        ? AnimatedScale(
            scale: isSelected ? 1 : 0.98,
            duration: animationDuration,
            curve: animationCurve,
            child: itemContent,
          )
        : itemContent;

    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Material(
        color: Colors.transparent,
        elevation: isSelected ? itemTheme?.selectedTabElevation ?? 0 : 0,
        borderRadius: borderRadius,
        child: InkWell(
          onTap: item.enabled
              ? () {
                  item.onTap();
                  if (widget.pages != null && (widget.pages!.isNotEmpty)) {
                    setState(() {
                      _internalIndex = index;
                    });
                  }
                }
              : (item.onDisabledTap == null
                    ? null
                    : () => item.onDisabledTap!.call()),
          onHover: item.enabled
              ? (value) {
                  setState(() {
                    _hoveredIndex = value ? index : -1;
                  });
                }
              : null,
          borderRadius: borderRadius,
          hoverColor: item.enabled ? hoverColor : Colors.transparent,
          splashColor: item.enabled
              ? widget.primaryColor.withValues(alpha: 0.12)
              : Colors.transparent,
          child: animatedItemContent,
        ),
      ),
    );
  }

  Widget _buildNavItemContent(
    BuildContext context,
    SidebarItem item,
    bool isSelected,
    bool isHovered,
    Color selectedIconColor,
    Color unselectedIconColor,
    double iconSize,
    double iconTextSpacing,
    TextStyle selectedTextStyle,
    TextStyle unselectedTextStyle,
  ) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final showText = constraints.maxWidth > 60;
        return Row(
          mainAxisAlignment: showText
              ? MainAxisAlignment.start
              : MainAxisAlignment.center,
          children: [
            _buildIconWithBadge(
              context,
              item,
              iconData: isSelected ? item.selectedIcon : item.icon,
              iconColor: isSelected ? selectedIconColor : unselectedIconColor,
              iconSize: iconSize,
            ),
            if (showText) ...[
              SizedBox(width: iconTextSpacing),
              Expanded(
                child: MarqueeText(
                  text: item.label,
                  isHovered: isHovered,
                  isSelected: isSelected,
                  style: isSelected ? selectedTextStyle : unselectedTextStyle,
                ),
              ),
            ],
          ],
        );
      },
    );
  }

  Widget _buildFooter(
    BuildContext context,
    bool isDark,
    Color textColor,
    Color borderColor,
  ) {
    return Container(
      key: const ValueKey('sidebarFooter'),

      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: borderColor, width: 1)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // User Profile Section
          if (widget.userName != null)
            LayoutBuilder(
              builder: (context, constraints) {
                final showText = constraints.maxWidth > 100;
                final maxAvatarSize = constraints.maxWidth
                    .clamp(0.0, 40.0)
                    .toDouble();
                return ClipRect(
                  child: Padding(
                    padding: EdgeInsets.only(
                      bottom: widget.showLogoutButton ? 8 : 0,
                    ),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: constraints.maxWidth,
                      ),
                      child: SizedBox(
                        width: constraints.maxWidth,
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox.square(
                              dimension: maxAvatarSize,
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: _buildUserAvatar(),
                              ),
                            ),
                            if (showText) ...[
                              const SizedBox(width: 12),
                              Flexible(
                                fit: FlexFit.tight,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      widget.userName!,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: textColor,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    if (widget.userSubtitle != null) ...[
                                      const SizedBox(height: 2),
                                      Text(
                                        widget.userSubtitle!,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF617589),
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),

          // Logout Button
          if (widget.showLogoutButton)
            LayoutBuilder(
              builder: (context, constraints) {
                final showText = constraints.maxWidth > 100;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Material(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                    child: InkWell(
                      onTap: widget.onLogout,
                      borderRadius: BorderRadius.circular(8),
                      hoverColor: Colors.red[100],
                      child: SizedBox(
                        width: constraints.maxWidth,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 8,
                            horizontal: showText ? 12 : 0,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.red[50],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisAlignment: showText
                                ? MainAxisAlignment.start
                                : MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.logout,
                                color: Colors.red[500],
                                size: 20,
                              ),
                              if (showText) ...[
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    widget.logoutText,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.red[500],
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _buildUserAvatar() {
    if (widget.userAvatar != null) return widget.userAvatar!;

    // آواتار پیش‌فرض با حرف اول نام
    final firstLetter = widget.userName != null && widget.userName!.isNotEmpty
        ? widget.userName![0].toUpperCase()
        : '?';

    final fallbackAvatar = CircleAvatar(
      radius: 20,
      backgroundColor: widget.primaryColor.withValues(alpha: 0.2),
      child: Text(
        firstLetter,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: widget.primaryColor,
        ),
      ),
    );

    if (widget.userImageUrl != null && widget.userImageUrl!.isNotEmpty) {
      return ClipOval(
        child: Image.network(
          widget.userImageUrl!,
          width: 40,
          height: 40,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return fallbackAvatar;
          },
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return fallbackAvatar;
          },
        ),
      );
    }

    return fallbackAvatar;
  }

  Widget _buildToggleButton(
    BuildContext context,
    bool isDark,
    Color iconColor,
  ) {
    final hoverColor = isDark
        ? Colors.white.withValues(alpha: 0.05)
        : widget.primaryColor.withValues(alpha: 0.08);

    return Container(
      padding: const EdgeInsets.all(8),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          onTap: _toggleSidebar,
          borderRadius: BorderRadius.circular(8),
          hoverColor: hoverColor,
          child: Container(
            padding: const EdgeInsets.all(8),
            child: Icon(
              _isExpanded
                  ? Icons.chevron_left_rounded
                  : Icons.chevron_right_rounded,
              color: iconColor,
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
}

/// Limits a non-flexible section (footer etc.) to the leftover panel space
/// and scrolls it inside, so the column can never overflow on short screens.
class _ShrinkableSection extends StatelessWidget {
  final Widget child;

  const _ShrinkableSection({required this.child});

  @override
  Widget build(BuildContext context) {
    return Flexible(
      fit: FlexFit.loose,
      child: SingleChildScrollView(child: child),
    );
  }
}
