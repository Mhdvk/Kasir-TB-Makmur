import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../colors/app_colors.dart';

/// Koleksi aset ikon SVG vektor terpusat.
abstract final class AppSvgIcons {
  /// Logo utama TB Makmur (Emblem bangunan / bata geometris)
  static const String brandLogo = '''
<svg viewBox="0 0 64 64" fill="none" xmlns="http://www.w3.org/2000/svg">
  <rect width="64" height="64" rx="16" fill="#EA580C"/>
  <path d="M14 29L32 15L50 29" stroke="#FFFFFF" stroke-width="4" stroke-linecap="round" stroke-linejoin="round"/>
  <rect x="18" y="31" width="12" height="8" rx="1.5" fill="#FFFFFF"/>
  <rect x="34" y="31" width="12" height="8" rx="1.5" fill="#FFFFFF"/>
  <rect x="24" y="42" width="16" height="8" rx="1.5" fill="#FED7AA"/>
</svg>
''';

  /// Quick Access: Tambah Barang Baru (Boks + Tanda Plus)
  static const String addProduct = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M12 3L4 7.5V16.5L12 21L15 19.3" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M20 12V7.5L12 3" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M4 7.5L12 12L20 7.5" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M12 12V21" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M18 15V21M15 18H21" stroke="#EA580C" stroke-width="2.2" stroke-linecap="round"/>
</svg>
''';

  /// Quick Access: Riwayat Transaksi / Nota
  static const String historyReceipt = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M5 3V21L8 19L11 21L14 19L17 21L20 19V3H5Z" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M9 8H16" stroke="currentColor" stroke-width="2" stroke-linecap="round"/>
  <path d="M9 12H16" stroke="currentColor" stroke-width="2" stroke-linecap="round"/>
  <path d="M9 16H13" stroke="#EA580C" stroke-width="2" stroke-linecap="round"/>
</svg>
''';

  /// Quick Access: Pengaturan Tarif Ongkir / Truk Armada
  static const String deliveryTruck = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M2 6H14V16H2V6Z" stroke="currentColor" stroke-width="2" stroke-linejoin="round"/>
  <path d="M14 9H18.5L22 12.5V16H14V9Z" stroke="currentColor" stroke-width="2" stroke-linejoin="round"/>
  <circle cx="6.5" cy="17.5" r="2" stroke="#EA580C" stroke-width="2"/>
  <circle cx="17.5" cy="17.5" r="2" stroke="#EA580C" stroke-width="2"/>
</svg>
''';

  /// Quick Access: Stok Menipis / Peringatan Gudang
  static const String lowStockAlert = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M12 3L2.5 19.5C2.1 20.2 2.6 21 3.4 21H20.6C21.4 21 21.9 20.2 21.5 19.5L12 3Z" stroke="currentColor" stroke-width="2" stroke-linejoin="round"/>
  <path d="M12 9V13.5" stroke="#EA580C" stroke-width="2.2" stroke-linecap="round"/>
  <circle cx="12" cy="17" r="1.2" fill="#EA580C"/>
</svg>
''';

  /// Nav: Kasir POS
  static const String posCashier = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <rect x="3" y="4" width="18" height="12" rx="2" stroke="currentColor" stroke-width="2"/>
  <path d="M7 20H17" stroke="currentColor" stroke-width="2" stroke-linecap="round"/>
  <path d="M12 16V20" stroke="currentColor" stroke-width="2" stroke-linecap="round"/>
  <path d="M7 9H11M7 12H9" stroke="currentColor" stroke-width="2" stroke-linecap="round"/>
  <rect x="14" y="8" width="3" height="4" rx="0.5" fill="currentColor"/>
</svg>
''';

  /// Nav: Home / Beranda
  static const String homeNav = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M3 10.5L12 3L21 10.5V20C21 20.55 20.55 21 20 21H15V14H9V21H4C3.45 21 3 20.55 3 20V10.5Z" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
''';

  /// Nav: Stok / Gudang
  static const String stockNav = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M12 2L3 7V17L12 22L21 17V7L12 2Z" stroke="currentColor" stroke-width="2" stroke-linejoin="round"/>
  <path d="M3 7L12 12L21 7" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M12 12V22" stroke="currentColor" stroke-width="2" stroke-linecap="round"/>
</svg>
''';
}

/// Widget pembungkus reusable untuk merender SVG string dengan dukungan dual-tone.
class PosSvgIcon extends StatelessWidget {
  const PosSvgIcon(
    this.svgString, {
    super.key,
    this.size = 24.0,
    this.primaryColor = AppColors.navy,
  });

  final String svgString;
  final double size;
  final Color primaryColor;

  String _colorToHex(Color c) {
    final r = (c.r * 255.0).round().toRadixString(16).padLeft(2, '0');
    final g = (c.g * 255.0).round().toRadixString(16).padLeft(2, '0');
    final b = (c.b * 255.0).round().toRadixString(16).padLeft(2, '0');
    return '#$r$g$b';
  }

  @override
  Widget build(BuildContext context) {
    final resolved = svgString.replaceAll('currentColor', _colorToHex(primaryColor));
    return SvgPicture.string(
      resolved,
      width: size,
      height: size,
    );
  }
}
