import 'package:flutter/material.dart';
import 'package:print_bluetooth_thermal/print_bluetooth_thermal.dart';
import '../../../core/database/app_database.dart';
import '../data/bluetooth_printer_service.dart';

class PrinterModalSheet extends StatefulWidget {
  const PrinterModalSheet({
    super.key,
    required this.sale,
    required this.items,
  });

  final Sale sale;
  final List<SaleItem> items;

  static Future<void> show(
    BuildContext context, {
    required Sale sale,
    required List<SaleItem> items,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => PrinterModalSheet(sale: sale, items: items),
    );
  }

  @override
  State<PrinterModalSheet> createState() => _PrinterModalSheetState();
}

class _PrinterModalSheetState extends State<PrinterModalSheet> {
  List<BluetoothInfo> _devices = [];
  bool _isLoading = true;
  bool _isPrinting = false;
  String? _connectedMac;
  String _statusMessage = 'Memuat perangkat printer Bluetooth...';

  @override
  void initState() {
    super.initState();
    _loadDevices();
  }

  Future<void> _loadDevices() async {
    setState(() {
      _isLoading = true;
      _statusMessage = 'Memindai printer Bluetooth yang terpasang...';
    });

    try {
      final isEnabled = await BluetoothPrinterService.isBluetoothEnabled();
      if (!isEnabled) {
        setState(() {
          _isLoading = false;
          _statusMessage = 'Bluetooth HP mati. Silakan nyalakan Bluetooth terlebih dahulu.';
        });
        return;
      }

      final devices = await BluetoothPrinterService.getPairedDevices();
      final isConnected = await BluetoothPrinterService.isConnected();

      setState(() {
        _devices = devices;
        _isLoading = false;
        _statusMessage = devices.isEmpty
            ? 'Tidak ada printer Bluetooth yang terpasang (paired). Pasangkan printer thermal Anda di Pengaturan Bluetooth HP.'
            : (isConnected
                ? 'Printer terhubung. Siap cetak.'
                : 'Pilih printer thermal untuk mencetak nota.');
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _statusMessage = 'Gagal memuat Bluetooth: $e';
      });
    }
  }

  Future<void> _connectAndPrint(BluetoothInfo device) async {
    setState(() {
      _isPrinting = true;
      _statusMessage = 'Menghubungkan ke ${device.name}...';
    });

    try {
      final connected = await BluetoothPrinterService.connect(device.macAdress);
      if (!connected) {
        setState(() {
          _isPrinting = false;
          _statusMessage = 'Gagal menghubungkan ke ${device.name}.';
        });
        return;
      }

      _connectedMac = device.macAdress;
      setState(() {
        _statusMessage = 'Mengirim data nota ke printer...';
      });

      final success = await BluetoothPrinterService.printReceipt(
        sale: widget.sale,
        items: widget.items,
      );

      if (mounted) {
        if (success) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Nota berhasil dicetak ke ${device.name}'),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.pop(context);
        } else {
          setState(() {
            _isPrinting = false;
            _statusMessage = 'Gagal mencetak nota ke printer.';
          });
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isPrinting = false;
          _statusMessage = 'Error saat mencetak: $e';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.65,
      ),
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Drag handle
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.print, color: Colors.amber),
                  SizedBox(width: 8),
                  Text(
                    'Pilih Printer Bluetooth',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ],
              ),
              IconButton(
                icon: const Icon(Icons.refresh),
                tooltip: 'Pindai Ulang',
                onPressed: _isLoading ? null : _loadDevices,
              ),
            ],
          ),
          const Divider(),

          // Status message
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.amber.shade50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              _statusMessage,
              style: TextStyle(fontSize: 12, color: Colors.amber.shade900),
            ),
          ),
          const SizedBox(height: 12),

          // Daftar Device
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator(color: Colors.amber))
                : _devices.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.bluetooth_searching, size: 48, color: Colors.grey.shade400),
                            const SizedBox(height: 8),
                            Text(
                              'Belum ada printer terpasang',
                              style: TextStyle(color: Colors.grey.shade600),
                            ),
                          ],
                        ),
                      )
                    : ListView.separated(
                        itemCount: _devices.length,
                        separatorBuilder: (_, __) => const Divider(height: 1),
                        itemBuilder: (_, i) {
                          final dev = _devices[i];
                          final isConnected = _connectedMac == dev.macAdress;

                          return ListTile(
                            leading: Icon(
                              Icons.print_outlined,
                              color: isConnected ? Colors.green : Colors.grey.shade700,
                            ),
                            title: Text(
                              dev.name.isEmpty ? 'Printer Thermal' : dev.name,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(dev.macAdress, style: const TextStyle(fontSize: 11)),
                            trailing: _isPrinting && _connectedMac == dev.macAdress
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(strokeWidth: 2),
                                  )
                                : FilledButton.tonal(
                                    onPressed: _isPrinting ? null : () => _connectAndPrint(dev),
                                    child: const Text('Cetak'),
                                  ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}
