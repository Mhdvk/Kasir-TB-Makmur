import 'package:esc_pos_utils_plus/esc_pos_utils_plus.dart';
import 'package:intl/intl.dart';
import '../../../core/database/app_database.dart';
import '../../../core/utils/currency.dart';

class ReceiptGenerator {
  /// Generate data byte ESC/POS untuk thermal printer 58mm atau 80mm
  static Future<List<int>> generateBytes({
    required Sale sale,
    required List<SaleItem> items,
    PaperSize paperSize = PaperSize.mm58,
    String storeName = 'TB MAKMUR',
    String storeAddress =
        'Jl. Raya Semampir No.81, Medokan Semampir, Kec. Sukolilo, Kota SBY, Jawa Timur 60119',
  }) async {
    final profile = await CapabilityProfile.load();
    final generator = Generator(paperSize, profile);
    final bytes = <int>[];

    final dateFormat = DateFormat('dd/MM/yyyy HH:mm');

    // Header Toko
    bytes.addAll(generator.text(
      storeName,
      styles: const PosStyles(
        align: PosAlign.center,
        height: PosTextSize.size2,
        width: PosTextSize.size2,
        bold: true,
      ),
    ));
    bytes.addAll(generator.text(
      'Bahan Bangunan & Material',
      styles: const PosStyles(align: PosAlign.center),
    ));
    bytes.addAll(generator.text(
      storeAddress,
      styles: const PosStyles(align: PosAlign.center),
    ));
    bytes.addAll(generator.hr());

    // Informasi Nota
    bytes.addAll(generator.row([
      PosColumn(text: 'No Nota:', width: 4),
      PosColumn(
        text: sale.receiptNo,
        width: 8,
        styles: const PosStyles(align: PosAlign.right, bold: true),
      ),
    ]));
    bytes.addAll(generator.row([
      PosColumn(text: 'Tanggal:', width: 4),
      PosColumn(
        text: dateFormat.format(sale.createdAt),
        width: 8,
        styles: const PosStyles(align: PosAlign.right),
      ),
    ]));
    bytes.addAll(generator.row([
      PosColumn(text: 'Pelanggan:', width: 4),
      PosColumn(
        text: sale.customerName,
        width: 8,
        styles: const PosStyles(align: PosAlign.right, bold: true),
      ),
    ]));

    if (sale.deliveryAddress != null && sale.deliveryAddress!.isNotEmpty) {
      bytes.addAll(generator.text(
        'Alamat Kirim: ${sale.deliveryAddress!}',
        styles: const PosStyles(align: PosAlign.left),
      ));
    }

    bytes.addAll(generator.hr());

    // Daftar Item Barang
    for (final item in items) {
      bytes.addAll(generator.text(
        item.productName,
        styles: const PosStyles(bold: true),
      ));
      bytes.addAll(generator.row([
        PosColumn(
          text: '${formatNum(item.qty)} ${item.unit} x ${formatRp(item.unitPrice)}',
          width: 7,
        ),
        PosColumn(
          text: formatRp(item.subtotal),
          width: 5,
          styles: const PosStyles(align: PosAlign.right),
        ),
      ]));
    }

    bytes.addAll(generator.hr());

    // Ringkasan Pembayaran
    bytes.addAll(generator.row([
      PosColumn(text: 'Subtotal:', width: 6),
      PosColumn(
        text: formatRp(sale.subtotal),
        width: 6,
        styles: const PosStyles(align: PosAlign.right),
      ),
    ]));

    if (sale.deliveryMode == 'delivery') {
      bytes.addAll(generator.row([
        PosColumn(text: 'Ongkir Armada:', width: 6),
        PosColumn(
          text: sale.shippingFee == 0 ? 'GRATIS' : formatRp(sale.shippingFee),
          width: 6,
          styles: const PosStyles(align: PosAlign.right),
        ),
      ]));
    }

    bytes.addAll(generator.row([
      PosColumn(
        text: 'TOTAL:',
        width: 6,
        styles: const PosStyles(bold: true, height: PosTextSize.size2),
      ),
      PosColumn(
        text: formatRp(sale.total),
        width: 6,
        styles: const PosStyles(align: PosAlign.right, bold: true, height: PosTextSize.size2),
      ),
    ]));

    bytes.addAll(generator.row([
      PosColumn(text: 'Tunai:', width: 6),
      PosColumn(
        text: formatRp(sale.paid),
        width: 6,
        styles: const PosStyles(align: PosAlign.right),
      ),
    ]));

    bytes.addAll(generator.row([
      PosColumn(text: 'Kembalian:', width: 6),
      PosColumn(
        text: formatRp(sale.change),
        width: 6,
        styles: const PosStyles(align: PosAlign.right, bold: true),
      ),
    ]));

    bytes.addAll(generator.hr());
    bytes.addAll(generator.text(
      'Terima Kasih Atas Kunjungan Anda!',
      styles: const PosStyles(align: PosAlign.center),
    ));
    bytes.addAll(generator.text(
      'Barang yang sudah dibeli tidak dapat ditukar/dikembalikan',
      styles: const PosStyles(align: PosAlign.center),
    ));

    bytes.addAll(generator.feed(2));
    bytes.addAll(generator.cut());

    return bytes;
  }
}
