# Wireframe & Arsitektur Fitur: Pengaturan & Perhitungan Ongkos Kirim Berbasis Radius

Dokumen spesifikasi UI wireframe dan arsitektur teknis bagaimana pemilik toko maupun kasir mengubah harga per kilometer (tarif pengiriman), serta cara kerja perhitungan ongkir otomatis pada POS offline toko bangunan (*building materials store*).

- **Prototipe Interaktif HTML (Bisa Diklik & Dites Penuh):** [wireframes/index.html](file:///C:/Portofolio/pos_toko/wireframes/index.html)
- **Ekspor Vektor Figma (10 Layar Siap Impor):** [wireframes/pos_toko_figma.svg](file:///C:/Portofolio/pos_toko/wireframes/pos_toko_figma.svg)

---

## 1. Dua Cara Mengubah Harga Pengiriman per Kilometer

Toko bangunan memiliki dua kebutuhan nyata dalam mengubah harga ongkos kirim:

```text
+-------------------------------------------------------------------------------+
|                       CARA MENGUBAH HARGA ONGKIR                              |
+---------------------------------------+---------------------------------------+
| 1. MASTER PENGATURAN TOKO (PERMANEN)  | 2. OVERRIDE CEPAT DI KASIR (TRANSAKSI)|
| - Diatur oleh: Pemilik Toko           | - Dilakukan oleh: Kasir yang bertugas |
| - Akses: Beranda -> Tarif Kirim       | - Akses: Langsung di Kartu Kasir      |
| - Tujuan: Mengubah patokan rumus/tier | - Tujuan: Nego ongkir / diskon khusus |
|   resmi per km saat harga BBM naik.   |   karena pelanggan beli banyak.       |
| - Tersimpan di: SQLite (Drift lokal). | - Tersimpan di: Struk transaksi ini.  |
+---------------------------------------+---------------------------------------+
```

---

## 2. Cara 1: Mengubah Tarif Master Toko (Layar 6: Pengaturan Tarif Toko)

Pemilik toko dapat membuka **Beranda -> Tarif Kirim** (atau tombol **`[⚙ Atur Tarif]`** di layar Kasir).

### Formulir yang Diisi Pemilik Toko:
1. **Tier Radius Bertingkat (Paling Banyak Digunakan Toko Bangunan):**
   * **Radius 0 - 3 km (Zona Dekat / Sekitar Toko):** `[ Rp 20.000 ]`
   * **Radius 3,1 - 5 km (Zona Kecamatan):** `[ Rp 35.000 ]`
   * **Radius 5,1 - 10 km (Zona Luar Kecamatan):** `[ Rp 55.000 ]`
   * **Tarif per KM Tambahan (> 10 km):** `[ Rp 5.000 ] / km`
2. **Syarat Bebas Ongkir (Opsional):**
   * **Minimal Belanja:** `[ Rp 1.500.000 ]` (Jika pelanggan belanja hebel/semen di atas nominal ini, ongkir otomatis menjadi Rp 0).

### Diagram Wireframe Layar 6: Pengaturan Tarif Toko
```text
+------------------------------------------+
| 13:05            Offline | [CONTOH DATA] |
+------------------------------------------+
| [< Beranda]             TARIF PENGIRIMAN |  <- Header Amber #B45309
+------------------------------------------+
| +-- INFO ------------------------------+ |
| | Konfigurasi Tarif Armada Toko        | |
| | Ubah tarif per km standar. Disimpan  | |
| | di SQLite lokal perangkat.           | |
| +--------------------------------------+ |
|                                          |
| 1. Tarif Radius Bertingkat (Tier)        |
| +--------------------------------------+ |
| | Radius 0 - 3 km (Zona Dekat)         | |
| |                         [ Rp 20.000 ]| |
| | Radius 3,1 - 5 km (Kecamatan)        | |
| |                         [ Rp 35.000 ]| |
| | Radius 5,1 - 10 km (Luar Kec.)       | |
| |                         [ Rp 55.000 ]| |
| | - - - - - - - - - - - - - - - - - -  | |
| | Tarif per km tambahan (> 10 km)      | |
| |                         [  Rp 5.000 ]| |
| +--------------------------------------+ |
|                                          |
| 2. Syarat Bebas Ongkir (Opsional)        |
| +--------------------------------------+ |
| | Minimal Belanja Bebas Ongkir (Rp):   | |
| | [ 1.500.000                        ] | |
| | Isi 0 jika tidak ada promo gratis.   | |
| +--------------------------------------+ |
+==========================================+
| [     Batal     ]   [##  Simpan Tarif  ##|
+------------------------------------------+
```

---

## 3. Cara 2: Mengubah Harga Langsung Saat Transaksi (Kasir Override)

Pada kasir toko bangunan, pembeli semen 40 sak sering meminta diskon ongkir ("Ongkirnya jadi 25 ribu aja ya mas"). Kasir tidak perlu masuk ke menu pengaturan.

### Alur Ketukan di Layar Kasir (Layar 3B):
1. Kartu pengiriman menampilkan hasil kalkulasi otomatis:
   `Ongkos Kirim: Rp 35.000 [Otomatis]  [✎ Ubah]`
2. Kasir mengetuk **`[✎ Ubah]`**.
3. Muncul kolom input nominal cepat:
   `Ongkir Baru (Rp): [ 25000 ]  [Terapkan]`
4. Begitu tombol **`[Terapkan]`** ditekan:
   * Label berubah menjadi **`[Manual/Nego]`**.
   * Muncul tombol **`[Reset]`** berwarna merah untuk mengembalikan ke tarif otomatis jika transaksi dibatalkan.
   * Total tagihan di dock bawah langsung berubah menjadi `Subtotal Barang (Rp 182.500) + Ongkir Nego (Rp 25.000) = Rp 207.500`.

### Diagram Wireframe Layar 3B (Dengan Tombol Ubah & Atur Tarif):

> [!NOTE]
> **Pembersihan Layar Kasir:** Tombol rekomendasi barang di bawah kolom pencarian telah dihapus. Layar Kasir kini terfokus hanya pada kolom pencarian ringkas, pilihan metode transaksi (**Bawa Sendiri** vs **Kirim Armada**), dan daftar produk (*product list*).
```text
+------------------------------------------+
| 13:05            Offline | [CONTOH DATA] |
+------------------------------------------+
| KASIR                            2 Item  |
+------------------------------------------+
| Metode Transaksi:                        |
| [ Bawa Sendiri ]    [## Kirim Armada ##] |
+------------------------------------------+
| +-- KARTU PENGIRIMAN ------------------+ |
| | Alamat Kirim / Proyek:  [⚙ Atur Tarif]| | <- Shortcut ke Pengaturan
| | [ Jl. Raya Cempaka No. 42 (Ruko)   ] | |
| |                                      | |
| | Jarak Radius dari Toko:              | |
| | [3 km] [## 5 km ##] [10 km] [15 km]  | |
| | Radius custom: [ 5,0 ] km            | |
| |                                      | |
| | Ongkir: Rp 35.000 [Otomatis] [✎ Ubah]| | <- Tombol Ubah Manual
| | (Radius 3,1 - 5 km Kecamatan)        | |
| +--------------------------------------+ |
+------------------------------------------+
| Semen Portland 50kg (2,5 sak) Rp 162.500 |
| Paku Payung 7cm (0,5 kg)       Rp 20.000 |
+==========================================+
| Subtotal Barang:              Rp 182.500 |
| Ongkos Kirim (Radius 5 km):    Rp 35.000 |
| ---------------------------------------- |
| TOTAL TAGIHAN:                Rp 217.500 |
| [##         Bayar Rp 217.500         ##] |
+------------------------------------------+
| [## Kasir ##]     [Beranda]       [Stok] |
+------------------------------------------+
```

---

## 4. Implementasi Kode Database SQLite Lokal (Drift)

Dalam Flutter/Dart, tabel `DeliveryConfigs` menyimpan nilai tarif master:

```dart
// Tabel Konfigurasi Tarif Pengiriman di SQLite (Drift)
class DeliveryConfigs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get tier1MaxKm => integer().withDefault(const Constant(3))();
  IntColumn get tier1Fee => integer().withDefault(const Constant(20000))();
  IntColumn get tier2MaxKm => integer().withDefault(const Constant(5))();
  IntColumn get tier2Fee => integer().withDefault(const Constant(35000))();
  IntColumn get tier3MaxKm => integer().withDefault(const Constant(10))();
  IntColumn get tier3Fee => integer().withDefault(const Constant(55000))();
  IntColumn get extraPerKm => integer().withDefault(const Constant(5000))(); // Tarif km tambahan
  IntColumn get freeShippingMinSpend => integer().withDefault(const Constant(1500000))();
}

// Fungsi Perhitungan Tarif di Dart:
int calculateShippingFee({
  required double km,
  required DeliveryConfig config,
  required int cartTotal,
  int? manualOverrideFee,
}) {
  // 1. Jika kasir memasukkan override nego, pakai harga nego kasir
  if (manualOverrideFee != null) return manualOverrideFee;

  // 2. Jika total belanja memenuhi syarat bebas ongkir
  if (config.freeShippingMinSpend > 0 && cartTotal >= config.freeShippingMinSpend) {
    return 0;
  }

  // 3. Hitung berdasarkan radius
  if (km <= config.tier1MaxKm) return config.tier1Fee;
  if (km <= config.tier2MaxKm) return config.tier2Fee;
  if (km <= config.tier3MaxKm) return config.tier3Fee;

  // 4. Di atas tier 3, tambahkan tarif extraPerKm
  final extraKm = (km - config.tier3MaxKm).ceil();
  return config.tier3Fee + (extraKm * config.extraPerKm);
}
```

---

## 5. Ringkasan Ekosistem Wireframe (10 Layar Lengkap)

1. **Layar 0 (Beranda):** Hub navigasi dengan kartu profil toko, ringkasan statistik (Barang, Menipis, Struk), serta menu cepat `Tambah Barang`, `Daftar Stok`, `Tarif Kirim`, dan `Stok Menipis`.
2. **Layar 1A & 1B (Daftar Stok):** Menampilkan daftar katalog dengan kebab menu (`⋮`) berisi 2 aksi (`Ubah` & `Hapus`), ambang menipis otomatis SQLite (`stok <= 5`), dan status kosong.
3. **Layar 2 (Form Barang):** Halaman penuh input barang baru/ubah barang tanpa input `Stok Min`, harga modal rahasia.
4. **Layar 3A, 3B, 3C (Kasir):** Pilihan `Bawa Sendiri` vs `Kirim Armada`, kartu pengiriman dengan chip radius instan, auto-hitung ongkir, tombol `[Ubah]` manual, shortcut `[⚙ Atur Tarif]`, dan peringatan error stok.
5. **Layar 4 (Bayar Tunai):** Rincian subtotal barang, ongkir, nominal diterima, pecahan cepat otomatis, dan keypad 3x4.
6. **Layar 5 (Struk Transaksi):** Header urut `[LOGO TOKO]` -> `[NAMA TOKO]` -> `[ALAMAT TOKO]`, daftar item, rincian pengiriman untuk supir, total, tunai, kembali, dan tombol Cetak/Bagikan.
7. **Layar 6 (Pengaturan Tarif Toko):** Form master untuk mengubah patokan harga per km dan syarat bebas ongkir secara permanen di SQLite.
