# Lab 3: Dicee (`com.flutterlabs.lab3_dicee`)

Ứng dụng tung hai viên xúc xắc ngẫu nhiên minh họa `StatefulWidget`, `setState()` và chia tỷ lệ `Row` + `Expanded`.

## Cấu trúc chính

- `lib/main.dart` — `DiceeApp` → `DicePage({this.random})`: quản lý `leftDiceNumber`, `rightDiceNumber`, `rollCount`; chạm vào bất kỳ viên xúc xắc nào (`Key('left_dice_btn')`, `Key('right_dice_btn')`) đều tung lại cả hai viên và cập nhật tổng điểm.
- `assets/images/dice1.png` .. `dice6.png` — Bộ 6 mặt xúc xắc PNG.
- `test/widget_test.dart` — Kiểm thử với `Random(42)` cố định.

## Mở rộng tiếp

- Thêm hiệu ứng lắc/xoay bằng `AnimationController` hoặc thêm nút chuyển chế độ 1–3 viên xúc xắc.

## Lệnh chạy & kiểm thử

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
