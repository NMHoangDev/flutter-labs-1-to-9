# Lab 1: I Am Rich (`com.flutterlabs.lab1_i_am_rich`)

Ứng dụng Flutter khởi đầu làm quen `MaterialApp`, `Scaffold`, `AppBar` và hiển thị tài nguyên ảnh cục bộ qua `AssetImage`.

## Cấu trúc chính

- `lib/main.dart` — Widget `IAmRichApp` dựng `Scaffold` nền `Colors.blueGrey`, `AppBar` tiêu đề `"I Am Rich"`, ảnh giữa màn hình.
- `assets/images/diamond.png` — Ảnh kim cương 512×512 PNG đã khai báo trong `pubspec.yaml`.
- `test/widget_test.dart` — Kiểm tra tiêu đề AppBar và đúng đường dẫn `AssetImage`.

## Lệnh chạy & kiểm thử

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
