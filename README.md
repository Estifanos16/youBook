# Lumina Books - Flutter Frontend

This directory contains the cross-platform Flutter application for the Lumina Books platform, migrated from native Jetpack Compose.

It is built utilizing **Clean Architecture** principles separated by a **Feature-first** folder layout, designed for high testability and maintainability.

---

## 🏗️ Architecture Layers

Each feature directory under `lib/features/` is split into three main layers:

### 1. Domain Layer (Pure Dart)
- **Entities**: Simple, immutable Dart models representing the business rules (no external package dependencies).
- **Repositories (Abstract)**: Interfaces defining contracts for data operations.
- **Use Cases**: Individual business logic operations.

### 2. Data Layer
- **Models**: Freezed/JsonSerializable classes mapping to/from JSON network packets and database schemas.
- **Repositories (Implementations)**: Orchestrate fetching remote data (via Dio) or reading/writing local cache (via Isar DB).
- **Data Sources**: Direct APIs for external sources (`RemoteDataSource` for REST, `LocalDataSource` for caching).

### 3. Presentation Layer
- **Widgets**: Reusable visual parts.
- **Screens**: Main page canvases.
- **Controllers / Providers**: Riverpod state management handling reactive UI variables.

---

## 🚀 Getting Started

### 1. Setup Environment
Ensure you have the Flutter SDK installed and updated.

### 2. Install Packages
Run the following command to download all dependencies:
```bash
flutter pub get
```

### 3. Generate Code
This project relies on build generators (Freezed, JsonSerializable, and Isar). Generate the boilerplate code:
```bash
# Run a one-time build
dart run build_runner build --delete-conflicting-outputs

# Or watch for modifications reactively
dart run build_runner watch --delete-conflicting-outputs
```

### 4. Run the Application
Choose your target emulator or platform and launch:
```bash
flutter run
```

---

## 📦 Key Packages Integrated

- **State Management**: `flutter_riverpod` + `riverpod_generator`
- **Routing**: `go_router` (supports deep links and session-based guards)
- **Networking**: `dio` + `pretty_dio_logger` (with automated JWT token refreshing)
- **Offline Storage**: `isar` + `isar_generator` (highly optimized local relational query database)
- **PDF Core**: `syncfusion_flutter_pdfviewer`
- **Asset Caching**: `cached_network_image`
