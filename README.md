# Asibah Library Management System

A Flutter-based mobile application designed for stationery stores to manage inventory, sales, purchases, profits, and reports efficiently.

## Features

- Inventory Management
- Add New Products
- Edit Existing Products
- Delete Products
- Search by Product Name or Category
- Sales Management
- Purchases Management
- Automatic Profit Calculation
- Low Stock Alerts
- Reports & Statistics Dashboard
- Offline Local Database Support

## Tech Stack

- Flutter
- Dart
- Clean Architecture
- Feature First Architecture
- Flutter Bloc (Cubit)
- Isar Database
- Go Router
- GetIt (Dependency Injection)
- JSON Serializable
- Build Runner
- Material 3

## Screenshots

### Splash Screen

![Splash](screenshots/splash.png)

### Home Screen

![Home](screenshots/home.png)

### Inventory Screen

![Inventory](screenshots/inventory.png)

### Sales Screen

![Sales](screenshots/sales.png)

### Purchases Screen

![Purchases](screenshots/purchases.png)

### Reports Screen

![Reports](screenshots/reports.png)

## Project Structure

```text
lib
├── core
│   ├── constants
│   ├── router
│   ├── services
│   ├── theme
│   ├── utils
│   └── widgets
│
├── features
│   ├── splash
│   ├── home
│   ├── inventory
│   ├── sales
│   ├── purchases
│   └── reports
```

## Getting Started

```bash
git clone https://github.com/your-username/asibah_library.git

cd asibah_library

flutter pub get

dart run build_runner build --delete-conflicting-outputs

flutter run
```

## Future Improvements

- Export Reports to PDF
- Cloud Backup & Restore
- Barcode Scanner Support
- Multi-User Support
- Advanced Analytics

## Author

************
Fatena Ahmad
************

## Author

Fatena Ahmad
