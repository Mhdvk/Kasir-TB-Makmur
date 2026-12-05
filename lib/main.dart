import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos_ui/pos_ui.dart';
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
          color: AppColors.surface,
          border: Border(top: BorderSide(color: AppColors.border, width: 1)),
        ),
        child: NavigationBar(
          height: 64,
          backgroundColor: AppColors.surface,
          elevation: 0,
          selectedIndex: _currentIndex,
          onDestinationSelected: _setTab,
          indicatorColor: AppColors.accentSoft,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          destinations: const [
            NavigationDestination(
              icon: PosSvgIcon(
                AppSvgIcons.posCashier,
                primaryColor: AppColors.textSecondary,
              ),
              selectedIcon: PosSvgIcon(
                AppSvgIcons.posCashier,
                primaryColor: AppColors.accent,
              ),
              label: 'Kasir',
            ),
            NavigationDestination(
              icon: PosSvgIcon(
                AppSvgIcons.homeNav,
                primaryColor: AppColors.textSecondary,
              ),
              selectedIcon: PosSvgIcon(
                AppSvgIcons.homeNav,
                primaryColor: AppColors.accent,
              ),
              label: 'Beranda',
            ),
            NavigationDestination(
              icon: PosSvgIcon(
                AppSvgIcons.stockNav,
                primaryColor: AppColors.textSecondary,
              ),
              selectedIcon: PosSvgIcon(
                AppSvgIcons.stockNav,
                primaryColor: AppColors.accent,
              ),
              label: 'Stok',
            ),
          ],
        ),
      ),
    );
  }
}
