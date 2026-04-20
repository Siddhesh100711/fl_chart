<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/Riverpod-00B4D8?style=for-the-badge&logo=dart&logoColor=white" alt="Riverpod" />
  <img src="https://img.shields.io/badge/REST_API-FF6F00?style=for-the-badge&logo=json&logoColor=white" alt="REST API" />
</p>

# 📊 Flutter REST Chart — API Data Visualization

> A clean, production-ready Flutter application that fetches data from a public REST API, processes JSON responses, and renders interactive bar charts — all built on a strict **MVVM** architecture with **Riverpod** state management.

---

## ✨ Key Features

- **Live REST API Integration** — Fetches real-time data from the [JSONPlaceholder](https://jsonplaceholder.typicode.com/) API using the `http` package.
- **JSON Data Parsing** — Deserializes raw JSON into strongly-typed Dart model classes with factory constructors.
- **Interactive Bar Charts** — Visualizes aggregated data (total post body length per user) with the `fl_chart` package, complete with touch tooltips and formatted axis labels.
- **Robust State Handling** — Gracefully manages **loading**, **data**, and **error** states using Riverpod's `AsyncValue.when()` pattern.
- **MVVM Architecture** — Maintains a clean separation of concerns across Models, ViewModels, and Views for maximum testability and maintainability.

---

## 🛠️ Tech Stack

| Technology | Purpose |
|---|---|
| [**Flutter**](https://flutter.dev/) | Cross-platform UI framework |
| [**Dart**](https://dart.dev/) | Programming language |
| [`http`](https://pub.dev/packages/http) `^1.6.0` | HTTP networking & API calls |
| [`fl_chart`](https://pub.dev/packages/fl_chart) `^1.2.0` | Beautiful, interactive chart rendering |
| [`flutter_riverpod`](https://pub.dev/packages/flutter_riverpod) `^3.3.1` | Reactive state management |

---

## 🏗️ Architecture Overview — MVVM

This project strictly follows the **Model-View-ViewModel (MVVM)** architectural pattern to ensure a clean separation of concerns:

```
┌─────────────────────────────────────────────────┐
│                    View                         │
│         (ChartView — ConsumerWidget)            │
│   Renders UI • Observes ViewModel state         │
└──────────────────────┬──────────────────────────┘
                       │  watches
┌──────────────────────▼──────────────────────────┐
│                 ViewModel                       │
│          (postProvider — FutureProvider)         │
│   Fetches API • Parses JSON • Builds chart data │
└──────────────────────┬──────────────────────────┘
                       │  uses
┌──────────────────────▼──────────────────────────┐
│                    Model                        │
│               (PostModel)                       │
│   Data class • fromJson factory constructor     │
└─────────────────────────────────────────────────┘
```

| Layer | Responsibility | Key File |
|---|---|---|
| **Model** | Defines the `PostModel` data class with typed fields and a `fromJson` factory for deserialization. | `lib/models/post_model.dart` |
| **ViewModel** | Houses the Riverpod `FutureProvider` that fetches data from the API, parses it into models, aggregates it, and maps it to chart-ready data. | `lib/viewmodels/post_viewmodel.dart` |
| **View** | A `ConsumerWidget` that watches the provider and renders the appropriate UI state — a loading spinner, an error message, or an interactive bar chart. | `lib/views/chart_view.dart` |

> **Why MVVM?** This pattern decouples business logic from UI code, making each layer independently testable and the codebase easier to scale.

---

## 📋 Prerequisites

Before you begin, ensure you have the following installed:

- **Flutter SDK** — `^3.11.0` or higher → [Install Flutter](https://docs.flutter.dev/get-started/install)
- **Dart SDK** — Included with Flutter
- **Android Studio** or **VS Code** — With the Flutter & Dart plugins installed
- **An emulator or physical device** — Android / iOS / Web
- **Git** — For cloning the repository

Verify your setup:

```bash
flutter doctor
```

---

## 🚀 Getting Started

Follow these steps to get the app running locally:

### 1. Clone the Repository

```bash
git clone https://github.com/your-username/flchart_rest.git
cd flchart_rest
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Run the App

```bash
flutter run
```

> 💡 **Tip:** To target a specific device, use `flutter run -d <device_id>`. Run `flutter devices` to list all available targets.

---

## ⚠️ Important — Android Internet Permission

> **🚨 CRITICAL FOR ANDROID USERS:**
>
> If you are testing on an **Android device or emulator**, you **must** ensure the Internet permission is declared in your `AndroidManifest.xml`. Without this, **all API calls will silently fail**.

Open the file at:

```
android/app/src/main/AndroidManifest.xml
```

And verify the following line is present **before** the `<application>` tag:

```xml
<uses-permission android:name="android.permission.INTERNET" />
```

If the line is missing, add it and rebuild the app. This permission is **not** required for iOS or Web targets.

---

## 🧪 How to Test

This project includes widget tests located in the `test/` directory.

### Run All Tests

```bash
flutter test
```

### Run a Specific Test File

```bash
flutter test test/widget_test.dart
```

### Run Tests with Verbose Output

```bash
flutter test --reporter expanded
```

> 💡 **Tip:** For unit-testing the ViewModel in isolation, consider mocking the `http.Client` using the [`mockito`](https://pub.dev/packages/mockito) package to avoid hitting the live API.

---

## 📁 Folder Structure

```
flchart_rest/
├── lib/
│   ├── main.dart                         # App entry point & MaterialApp config
│   │
│   ├── models/
│   │   └── post_model.dart               # PostModel data class with fromJson
│   │
│   ├── viewmodels/
│   │   └── post_viewmodel.dart           # FutureProvider — API fetch & data processing
│   │
│   └── views/
│       └── chart_view.dart               # ConsumerWidget — BarChart UI with state handling
│
├── test/
│   └── widget_test.dart                  # Widget / unit tests
│
├── android/                              # Android platform files
├── ios/                                  # iOS platform files
├── web/                                  # Web platform files
├── pubspec.yaml                          # Dependencies & project metadata
└── README.md                             # You are here!
```

---

## 📸 How It Works

1. **On app launch**, the `ChartView` widget mounts and watches the `postProvider`.
2. The provider fires an HTTP `GET` request to `https://jsonplaceholder.typicode.com/posts`.
3. The raw JSON response is parsed into a `List<PostModel>` using the `fromJson` factory.
4. Posts are **aggregated by `userId`** — summing the character length of each post body.
5. The aggregated data is mapped to `BarChartGroupData` objects for `fl_chart`.
6. The interactive bar chart is rendered with **touch tooltips**, **formatted Y-axis labels** (e.g., `1.5K`), and **user-labeled X-axis**.

---

## 🤝 Contributing

Contributions, issues, and feature requests are welcome! Feel free to open an issue or submit a pull request.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

---

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

---

<p align="center">
  Built with ❤️ using Flutter & Riverpod
</p>
