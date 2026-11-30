import 'package:intl/intl.dart';

final _rp = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
String formatRp(num v) => _rp.format(v);

/// Angka tanpa simbol, mis. 1.250.000
final _num = NumberFormat.decimalPattern('id_ID');
String formatNum(num v) => _num.format(v);

/// "Rp 12.500" / "12.500" -> 12500
int parseRp(String s) => int.tryParse(s.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;

/// "2,5" atau "2.5" -> 2.5
double parseQty(String s) => double.tryParse(s.trim().replaceAll(',', '.')) ?? 0;
