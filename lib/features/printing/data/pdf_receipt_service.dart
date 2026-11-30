import 'dart:typed_data';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../../../core/database/app_database.dart';
import '../../../core/utils/currency.dart';

class PdfReceiptService {
  /// Generate dokumen PDF nota belanja TB Makmur
  static Future<Uint8List> generatePdfBytes({
    required Sale sale,
    required List<SaleItem> items,
    String storeName = 'TB MAKMUR',
    String storeAddress =
        'Jl. Raya Semampir No.81, Medokan Semampir, Kec. Sukolilo, Kota SBY, Jawa Timur 60119',
  }) async {
    final pdf = pw.Document();
    final dateFormat = DateFormat('dd/MM/yyyy HH:mm');

    // Menggunakan format thermal roll (panjang 58mm x dinamis)
    const rollFormat = PdfPageFormat(
      58 * PdfPageFormat.mm,
      double.infinity,
      marginAll: 3 * PdfPageFormat.mm,
    );

    pdf.addPage(
      pw.Page(
        pageFormat: rollFormat,
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.stretch,
            children: [
              // Header Toko
              pw.Center(
                child: pw.Text(
                  storeName,
                  style: pw.TextStyle(
                    fontWeight: pw.FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
              pw.Center(
                child: pw.Text(
                  'Bahan Bangunan & Perlengkapan Rumah',
                  style: const pw.TextStyle(fontSize: 7),
                ),
              ),
              pw.Center(
                child: pw.Text(
                  storeAddress,
                  style: const pw.TextStyle(fontSize: 7),
                ),
              ),
              pw.SizedBox(height: 4),
              pw.Divider(thickness: 0.5),

              // Detail Nota
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text('No:', style: const pw.TextStyle(fontSize: 7)),
                  pw.Text(
                    sale.receiptNo,
                    style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 8),
                  ),
                ],
              ),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text('Tgl:', style: const pw.TextStyle(fontSize: 7)),
                  pw.Text(
                    dateFormat.format(sale.createdAt),
                    style: const pw.TextStyle(fontSize: 7),
                  ),
                ],
              ),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text('Pelanggan:', style: const pw.TextStyle(fontSize: 7)),
                  pw.Text(
                    sale.customerName,
                    style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 8),
                  ),
                ],
              ),
              if (sale.deliveryAddress != null && sale.deliveryAddress!.isNotEmpty) ...[
                pw.Text(
                  'Alamat Kirim: ${sale.deliveryAddress}',
                  style: const pw.TextStyle(fontSize: 6),
                ),
              ],
              pw.Divider(thickness: 0.5),

              // Item Barang
              ...items.map((item) {
                return pw.Padding(
                  padding: const pw.EdgeInsets.symmetric(vertical: 2),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        item.productName,
                        style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 8),
                      ),
                      pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                        children: [
                          pw.Text(
                            '${formatNum(item.qty)} ${item.unit} x ${formatRp(item.unitPrice)}',
                            style: const pw.TextStyle(fontSize: 7),
                          ),
                          pw.Text(
                            formatRp(item.subtotal),
                            style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 8),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }),
              pw.Divider(thickness: 0.5),

              // Subtotal & Ongkir
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text('Subtotal:', style: const pw.TextStyle(fontSize: 7)),
                  pw.Text(formatRp(sale.subtotal), style: const pw.TextStyle(fontSize: 7)),
                ],
              ),
              if (sale.deliveryMode == 'delivery') ...[
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text('Ongkir Armada:', style: const pw.TextStyle(fontSize: 7)),
                    pw.Text(
                      sale.shippingFee == 0 ? 'GRATIS' : formatRp(sale.shippingFee),
                      style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 7),
                    ),
                  ],
                ),
              ],
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(
                    'TOTAL:',
                    style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 9),
                  ),
                  pw.Text(
                    formatRp(sale.total),
                    style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 9),
                  ),
                ],
              ),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text('Tunai:', style: const pw.TextStyle(fontSize: 7)),
                  pw.Text(formatRp(sale.paid), style: const pw.TextStyle(fontSize: 7)),
                ],
              ),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text('Kembalian:', style: const pw.TextStyle(fontSize: 7)),
                  pw.Text(
                    formatRp(sale.change),
                    style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 7),
                  ),
                ],
              ),
              pw.Divider(thickness: 0.5),

              // Footer
              pw.Center(
                child: pw.Text(
                  'Terima Kasih Atas Kunjungan Anda!',
                  style: const pw.TextStyle(fontSize: 7),
                ),
              ),
              pw.Center(
                child: pw.Text(
                  'Barang yang dibeli tidak dapat ditukar',
                  style: const pw.TextStyle(fontSize: 6),
                ),
              ),
            ],
          );
        },
      ),
    );

    return pdf.save();
  }

  /// Buka preview / cetak PDF sistem
  static Future<void> printReceipt({
    required Sale sale,
    required List<SaleItem> items,
  }) async {
    final pdfBytes = await generatePdfBytes(sale: sale, items: items);
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdfBytes,
      name: 'Nota_${sale.receiptNo}.pdf',
    );
  }

  /// Bagikan file PDF struk (misal via WhatsApp atau Bluetooth)
  static Future<void> shareReceipt({
    required Sale sale,
    required List<SaleItem> items,
  }) async {
    final pdfBytes = await generatePdfBytes(sale: sale, items: items);
    await Printing.sharePdf(
      bytes: pdfBytes,
      filename: 'Nota_${sale.receiptNo}.pdf',
    );
  }
}
