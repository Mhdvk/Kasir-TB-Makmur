import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/app_svg_icons.dart';
import 'features/home/presentation/home_screen.dart';
import 'features/inventory/presentation/inventory_screen.dart';
import 'features/pos/presentation/pos_screen.dart';
import 'features/splash/presentation/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: PosApp()));
}

class PosApp extends StatelessWidget {
  const PosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TB Makmur POS',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SplashScreen(nextScreen: MainNavigationScreen()),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  // Default mulai di tengah: Beranda (Home)
  int _currentIndex = 1;

  void _setTab(int index) {
    if (_currentIndex != index) {
      setState(() => _currentIndex = index);
    }
  }

  Widget _navSvgIcon(String svg, bool isSelected) {
    final hex = isSelected ? '#EA580C' : '#64748B';
    return SvgPicture.string(
      svg.replaceAll('currentColor', hex),
      width: 24,
      height: 24,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          const PosScreen(),
          HomeScreen(onNavigateTab: _setTab),
          const InventoryScreen(),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: AppColors.border, width: 1)),
        ),
        child: NavigationBar(
          height: 64,
          backgroundColor: Colors.white,
          elevation: 0,
          selectedIndex: _currentIndex,
          onDestinationSelected: _setTab,
          indicatorColor: AppColors.accentSoft,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          destinations: [
            NavigationDestination(
              icon: _navSvgIcon(AppSvgIcons.posCashier, false),
              selectedIcon: _navSvgIcon(AppSvgIcons.posCashier, true),
              label: 'Kasir',
            ),
            NavigationDestination(
              icon: _navSvgIcon(AppSvgIcons.homeNav, false),
              selectedIcon: _navSvgIcon(AppSvgIcons.homeNav, true),
              label: 'Beranda',
            ),
            NavigationDestination(
              icon: _navSvgIcon(AppSvgIcons.stockNav, false),
              selectedIcon: _navSvgIcon(AppSvgIcons.stockNav, true),
              label: 'Stok',
            ),
          ],
        ),
      ),
    );
  }
}
