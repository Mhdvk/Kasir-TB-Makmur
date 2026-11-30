lib/
├─ main.dart
├─ core/
│  ├─ database/app_database.dart      (+ .g.dart hasil build_runner)
│  └─ utils/currency.dart
└─ features/
   ├─ inventory/
   │  ├─ data/product_repository.dart
   │  └─ presentation/ inventory_screen, product_form_sheet, inventory_providers
   ├─ pos/            (berikutnya: cart notifier + UI kasir)
   │  └─ data/checkout_repository.dart
   └─ printing/       (berikutnya: receipt_builder, printer_service, pdf_export)
