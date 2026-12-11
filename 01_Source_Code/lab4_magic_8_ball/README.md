# Lab 4: Challenge 1 — Magic 8 Ball (`com.flutterlabs.lab4_magic_8_ball`)

Ứng dụng dự đoán câu trả lời ngẫu nhiên với quả cầu số 8 và hiệu ứng chuyển cảnh `AnimatedSwitcher`.

## Cấu trúc chính

- `lib/main.dart` — `Magic8BallApp` → `BallPage` → `Ball({this.random})`: chạm vào nút quả cầu (`Key('magic_ball_btn')`) để đổi `ballNumber` ngẫu nhiên (`1..5`) và tăng bộ đếm `askCount`.
- `assets/images/ball1.png` .. `ball5.png` — 5 trạng thái câu trả lời (`YES`, `NO`, `ASK AGAIN LATER`, `THE ANSWER IS YES`, `I HAVE NO IDEA`).
- `test/widget_test.dart` — Kiểm thử trạng thái khởi tạo và chuyển đổi khi bấm.

## Mở rộng tiếp

- Thêm danh sách câu trả lời tùy biến hoặc kích hoạt lắc máy qua `sensors_plus`.

## Lệnh chạy & kiểm thử

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
