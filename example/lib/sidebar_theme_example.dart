import 'package:material_ui/material_ui.dart';
import 'package:vertical_tab_bar/vertical_tab_bar.dart';

class SidebarThemeExamplePage extends StatefulWidget {
  const SidebarThemeExamplePage({super.key});

  @override
  State<SidebarThemeExamplePage> createState() =>
      _SidebarThemeExamplePageState();
}

class _SidebarThemeExamplePageState extends State<SidebarThemeExamplePage> {
  int _selectedIndex = 0;
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    final isDark = _isDarkMode;
    final theme = VerticalTabBarTheme(
      selectedTabDecoration: BoxDecoration(
        color: isDark ? const Color(0xFF193A57) : const Color(0xFFE5F2FF),
      ),
      unselectedTabDecoration: const BoxDecoration(color: Colors.transparent),
      backgroundColor: isDark
          ? const Color(0xFF101922)
          : const Color(0xFFF7FAFC),
      dividerColor: isDark ? const Color(0xFF293642) : const Color(0xFFE1E8EF),
      tabDividerColor: isDark
          ? const Color(0xFF1F2B36)
          : const Color(0xFFF0F2F4),
      selectedTextStyle: TextStyle(
        color: isDark ? const Color(0xFF9CCBFF) : const Color(0xFF137FEC),
        fontSize: 14,
        fontWeight: FontWeight.bold,
      ),
      unselectedTextStyle: TextStyle(
        color: isDark ? const Color(0xFFB7C4D0) : const Color(0xFF5F6F7F),
        fontSize: 14,
      ),
      selectedIconColor: isDark
          ? const Color(0xFF9CCBFF)
          : const Color(0xFF137FEC),
      unselectedIconColor: isDark
          ? const Color(0xFFB7C4D0)
          : const Color(0xFF748494),
      iconSize: 22,
      iconTextSpacing: 10,
      tabPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      tabBorderRadius: BorderRadius.circular(10),
      selectedTabElevation: isDark ? 0 : 1,
      animationDuration: const Duration(milliseconds: 250),
      animationCurve: Curves.easeInOutCubic,
      enableScaleAnimation: true,
      enableFadeAnimation: true,
      enableSlideAnimation: true,
    );

    return Theme(
      data: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF137FEC),
          brightness: isDark ? Brightness.dark : Brightness.light,
        ),
        useMaterial3: true,
      ),
      child: Builder(
        builder: (context) => Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            appBar: AppBar(
              title: const Text('دموی کامل تم Sidebar'),
              actions: [
                IconButton(
                  tooltip: isDark ? 'حالت روشن' : 'حالت تاریک',
                  onPressed: () => setState(() => _isDarkMode = !_isDarkMode),
                  icon: Icon(
                    isDark
                        ? Icons.light_mode_outlined
                        : Icons.dark_mode_outlined,
                  ),
                ),
              ],
            ),
            body: VerticalTabBar.sidebar(
              appTitle: const Text('پنل مدیریت'),
              logoIcon: const Icon(
                Icons.dashboard_customize,
                color: Colors.white,
                size: 20,
              ),
              primaryColor: const Color(0xFF137FEC),
              theme: theme,
              items: [
                SidebarItem(
                  icon: Icons.dashboard_outlined,
                  selectedIcon: Icons.dashboard,
                  label: 'داشبورد',
                  isSelected: _selectedIndex == 0,
                  onTap: () => setState(() => _selectedIndex = 0),
                ),
                SidebarItem(
                  icon: Icons.people_outline,
                  selectedIcon: Icons.people,
                  label: 'کاربران',
                  isSelected: _selectedIndex == 1,
                  badge: const TabBadge(count: 4, color: Color(0xFF13A88A)),
                  onTap: () => setState(() => _selectedIndex = 1),
                ),
                SidebarItem(
                  icon: Icons.analytics_outlined,
                  selectedIcon: Icons.analytics,
                  label: 'گزارش‌ها',
                  isSelected: _selectedIndex == 2,
                  onTap: () => setState(() => _selectedIndex = 2),
                ),
                SidebarItem(
                  icon: Icons.settings_outlined,
                  selectedIcon: Icons.settings,
                  label: 'تنظیمات',
                  isSelected: _selectedIndex == 3,
                  onTap: () => setState(() => _selectedIndex = 3),
                ),
              ],
              pages: const [
                _ThemeDemoContent(
                  title: 'داشبورد',
                  description:
                      'رنگ و شکل آیتم انتخاب‌شده را در نوار کناری ببینید.',
                  icon: Icons.dashboard_customize,
                ),
                _ThemeDemoContent(
                  title: 'مدیریت کاربران',
                  description: 'نشان کنار آیتم کاربران یک نمونه از badge است.',
                  icon: Icons.people_alt_outlined,
                ),
                _ThemeDemoContent(
                  title: 'گزارش‌ها',
                  description: 'برای بررسی تغییر صفحه، بین تب‌ها جابه‌جا شوید.',
                  icon: Icons.bar_chart,
                ),
                _ThemeDemoContent(
                  title: 'تنظیمات',
                  description: 'از دکمه بالای صفحه برای بررسی حالت روشن و تاریک استفاده کنید.',
                  icon: Icons.tune,
                ),
              ],
              userName: 'کاربر نمونه',
              userSubtitle: 'مدیر سیستم',
              showLogoutButton: true,
              onLogout: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('نمونه دکمه خروج')),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _ThemeDemoContent extends StatelessWidget {
  const _ThemeDemoContent({
    required this.title,
    required this.description,
    required this.icon,
  });

  final String title;
  final String description;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 72, color: colors.primary),
              const SizedBox(height: 20),
              Text(
                title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Text(
                description,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 28),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'موارد قابل بررسی',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),
                      const Text('• رنگ پس‌زمینه، متن و آیکن در هر دو حالت'),
                      const Text('• اندازه آیکن، فاصله‌گذاری و گوشه‌های آیتم'),
                      const Text('• تغییر تب، badge، فوتر و حالت روشن/تاریک'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
