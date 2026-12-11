# Lab 5: Xylophone (`com.flutterlabs.lab5_xylophone`)

Ứng dụng đàn Xylophone 7 phím màu cầu vồng sử dụng package `audioplayers` phát 7 nốt nhạc WAV thật (C4–B4).

## Cấu trúc chính

- `lib/main.dart` — `XylophoneApp({this.onPlayNote})` quản lý vòng đời `AudioPlayer`, dựng 7 phím `Expanded` (`Key('xylophone_key_1')`..`7`) qua helper `_buildKey`.
- `assets/audio/note1.wav` .. `note7.wav` — 7 tệp PCM WAV 44.1 kHz tổng hợp đúng tần số Đô–Si.
- `android/gradle.properties` — Đã cấu hình `kotlin.incremental=false` để tránh lỗi khóa cache Kotlin của `audioplayers_android` trên Windows.
- `test/widget_test.dart` — Kiểm thử bấm đủ 7 phím theo thứ tự `[1..7]` thông qua callback `onPlayNote`.

## Lệnh chạy & kiểm thử

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
