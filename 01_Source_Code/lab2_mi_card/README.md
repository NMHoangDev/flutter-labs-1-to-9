# Lab 2: MiCard (`com.flutterlabs.lab2_mi_card`)

Ứng dụng danh thiếp cá nhân minh họa bố cục `SafeArea`, `Column`, `CircleAvatar`, `Divider`, `Card`, `ListTile`, phông chữ Google Fonts và sao chép Clipboard.

## Cấu trúc chính

- `lib/main.dart` — `MiCardApp` → `MiCardScreen` với `GoogleFonts.pacifico` & `GoogleFonts.sourceSans3`, chạm vào thẻ số điện thoại/email sẽ sao chép vào `Clipboard` và hiển thị `SnackBar`.
- `assets/images/avatar.png` — Ảnh đại diện 512×512 PNG.
- `test/widget_test.dart` — Kiểm thử giao diện và `SnackBar` sao chép (mock `SystemChannels.platform` và tắt tải font runtime trong test).

## Mở rộng tiếp

- Cập nhật `phoneNumber`, `emailAddress` hoặc thêm thẻ mạng xã hội (`ListTile`) kết hợp package `url_launcher`.

## Lệnh chạy & kiểm thử

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
