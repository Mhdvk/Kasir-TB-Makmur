import 'package:print_bluetooth_thermal/print_bluetooth_thermal.dart';
import 'receipt_generator.dart';
import '../../../core/database/app_database.dart';

class BluetoothPrinterService {
  /// Cek status Bluetooth menyala
  static Future<bool> isBluetoothEnabled() async {
    return await PrintBluetoothThermal.bluetoothEnabled;
  }

  /// Cek apakah izin Bluetooth sudah diberikan
  static Future<bool> isPermissionGranted() async {
    return await PrintBluetoothThermal.isPermissionBluetoothGranted;
  }

  /// Ambil daftar perangkat printer Bluetooth yang sudah dipasangkan (paired)
  static Future<List<BluetoothInfo>> getPairedDevices() async {
    return await PrintBluetoothThermal.pairedBluetooths;
  }

  /// Sambungkan ke printer berdasarkan MAC address
  static Future<bool> connect(String macAddress) async {
    return await PrintBluetoothThermal.connect(macPrinterAddress: macAddress);
  }

  /// Cek status koneksi printer saat ini
  static Future<bool> isConnected() async {
    return await PrintBluetoothThermal.connectionStatus;
  }

  /// Putuskan koneksi
  static Future<bool> disconnect() async {
    return await PrintBluetoothThermal.disconnect;
  }

  /// Cetak data nota ke printer thermal Bluetooth yang terhubung
  static Future<bool> printReceipt({
    required Sale sale,
    required List<SaleItem> items,
  }) async {
    final connected = await isConnected();
    if (!connected) return false;

    final bytes = await ReceiptGenerator.generateBytes(
      sale: sale,
      items: items,
    );

    return await PrintBluetoothThermal.writeBytes(bytes);
  }
}
