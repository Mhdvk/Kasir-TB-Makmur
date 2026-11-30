import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/currency.dart';
import '../../pos/presentation/pos_providers.dart';

class DeliverySettingsScreen extends ConsumerStatefulWidget {
  const DeliverySettingsScreen({super.key});

  @override
  ConsumerState<DeliverySettingsScreen> createState() => _DeliverySettingsScreenState();
}

class _DeliverySettingsScreenState extends ConsumerState<DeliverySettingsScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _tier1KmController;
  late final TextEditingController _tier1FeeController;
  late final TextEditingController _tier2KmController;
  late final TextEditingController _tier2FeeController;
  late final TextEditingController _tier3KmController;
  late final TextEditingController _tier3FeeController;
  late final TextEditingController _extraKmController;
  late final TextEditingController _freeShippingMinController;
  late final TextEditingController _addressController;

  bool _isInitialized = false;
  bool _isSaving = false;

  @override
  void dispose() {
    if (_isInitialized) {
      _tier1KmController.dispose();
      _tier1FeeController.dispose();
      _tier2KmController.dispose();
      _tier2FeeController.dispose();
      _tier3KmController.dispose();
      _tier3FeeController.dispose();
      _extraKmController.dispose();
      _freeShippingMinController.dispose();
      _addressController.dispose();
    }
    super.dispose();
  }

  void _initControllers(dynamic config) {
    if (_isInitialized || config == null) return;
    _tier1KmController = TextEditingController(text: formatNum(config.tier1MaxKm));
    _tier1FeeController = TextEditingController(text: formatNum(config.tier1Fee));
    _tier2KmController = TextEditingController(text: formatNum(config.tier2MaxKm));
    _tier2FeeController = TextEditingController(text: formatNum(config.tier2Fee));
    _tier3KmController = TextEditingController(text: formatNum(config.tier3MaxKm));
    _tier3FeeController = TextEditingController(text: formatNum(config.tier3Fee));
    _extraKmController = TextEditingController(text: formatNum(config.extraPerKm));
    _freeShippingMinController = TextEditingController(text: formatNum(config.freeShippingMinSpend));
    _addressController = TextEditingController(text: config.storeAddress);
    _isInitialized = true;
  }

  Future<void> _saveConfig() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);

    try {
      final repo = ref.read(deliveryConfigRepositoryProvider);
      await repo.updateDeliveryConfig(
        tier1MaxKm: parseQty(_tier1KmController.text),
        tier1Fee: parseRp(_tier1FeeController.text),
        tier2MaxKm: parseQty(_tier2KmController.text),
        tier2Fee: parseRp(_tier2FeeController.text),
        tier3MaxKm: parseQty(_tier3KmController.text),
        tier3Fee: parseRp(_tier3FeeController.text),
        extraPerKm: parseRp(_extraKmController.text),
        freeShippingMinSpend: parseRp(_freeShippingMinController.text),
        storeAddress: _addressController.text.trim(),
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Tarif armada TB Makmur berhasil diperbarui'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gagal menyimpan: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final configAsync = ref.watch(deliveryConfigStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Tarif & Pengaturan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            Text('Pengiriman Armada TB Makmur', style: TextStyle(fontSize: 12, color: Colors.white70)),
          ],
        ),
        backgroundColor: AppColors.navy,
        foregroundColor: Colors.white,
      ),
      body: configAsync.when(
        loading: () => const Center(child: CircularProgressIndicator(color: AppColors.accent)),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (config) {
          if (config != null) _initControllers(config);
          if (!_isInitialized) {
            return const Center(child: CircularProgressIndicator(color: Colors.amber));
          }

          return Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Alamat Toko
                const Text(
                  'Lokasi Toko Fisik',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _addressController,
                  decoration: const InputDecoration(
                    labelText: 'Alamat Toko',
                    prefixIcon: Icon(Icons.store_outlined),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 20),

                // Tarif Radius Bertingkat
                const Text(
                  'Tarif Radius Pengiriman Armada',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                const SizedBox(height: 8),

                // Tier 1
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Radius Dekat (Tier 1)', style: TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: _tier1KmController,
                                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                decoration: const InputDecoration(labelText: 'Batas Max (KM)', border: OutlineInputBorder()),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextFormField(
                                controller: _tier1FeeController,
                                keyboardType: TextInputType.number,
                                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                decoration: const InputDecoration(labelText: 'Tarif (Rp)', prefixText: 'Rp ', border: OutlineInputBorder()),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),

                // Tier 2
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Radius Sedang (Tier 2)', style: TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: _tier2KmController,
                                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                decoration: const InputDecoration(labelText: 'Batas Max (KM)', border: OutlineInputBorder()),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextFormField(
                                controller: _tier2FeeController,
                                keyboardType: TextInputType.number,
                                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                decoration: const InputDecoration(labelText: 'Tarif (Rp)', prefixText: 'Rp ', border: OutlineInputBorder()),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),

                // Tier 3
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Radius Jauh (Tier 3)', style: TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: _tier3KmController,
                                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                decoration: const InputDecoration(labelText: 'Batas Max (KM)', border: OutlineInputBorder()),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextFormField(
                                controller: _tier3FeeController,
                                keyboardType: TextInputType.number,
                                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                decoration: const InputDecoration(labelText: 'Tarif (Rp)', prefixText: 'Rp ', border: OutlineInputBorder()),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Tambahan per KM & Gratis Ongkir
                TextFormField(
                  controller: _extraKmController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(
                    labelText: 'Tambahan per KM di atas Tier 3',
                    prefixText: 'Rp ',
                    suffixText: '/ km',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _freeShippingMinController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(
                    labelText: 'Gratis Ongkir Jika Belanja Minimal',
                    prefixText: 'Rp ',
                    helperText: 'Isi 0 jika tidak ada gratis ongkir',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 24),

                SizedBox(
                  height: 48,
                  child: FilledButton.icon(
                    onPressed: _isSaving ? null : _saveConfig,
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.amber.shade800,
                    ),
                    icon: _isSaving
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                          )
                        : const Icon(Icons.save),
                    label: Text(_isSaving ? 'Menyimpan...' : 'Simpan Pengaturan Tarif'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
