# Flutter Labs 1–9 — Complete Standalone Android & Web Apps (Developer Handover Guide)

[![Flutter](https://img.shields.io/badge/Flutter-3.50.2%20(stable)-02569B?logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-%5E3.14.2-0175C2?logo=dart)](https://dart.dev)
[![Android](https://img.shields.io/badge/Android%20SDK-36%20(Tested%20API%2035%20ADB)-3DDC84?logo=android)](https://developer.android.com)
[![Tests](https://img.shields.io/badge/Tests-19%2F19%20Passing-10B981)](#4-chạy-kiểm-thử--build-hàng-loạt)
[![Analyzer](https://img.shields.io/badge/flutter%20analyze-0%20issues-10B981)](#4-chạy-kiểm-thử--build-hàng-loạt)

Trọn bộ **9 bài Lab Flutter thực hành** từ cơ bản đến nâng cao (`I Am Rich` → `Clima`), được tổ chức thành **9 dự án Flutter độc lập hoàn toàn** (không gộp chung một app). Mỗi Lab đều có mã nguồn sạch, tài nguyên cục bộ tự đóng gói, Unit/Widget Test tự động, APK cài đặt trực tiếp trên ADB, ảnh chụp đa trạng thái và video quay màn hình thực tế.

Tài liệu này được viết theo chuẩn **Developer Handover** để bất kỳ lập trình viên nào clone về đều có thể **cài môi trường, chạy thử, kiểm thử, sửa lỗi và phát triển tiếp** (mở rộng tính năng hoặc làm thêm Lab 10+ / Team Project) trong vài phút.

---

## Mục Lục

1. [Cấu Trúc Kho Mã Nguồn](#1-cấu-trúc-kho-mã-nguồn)
2. [Yêu Cầu Môi Trường & Cài Đặt Toolchain](#2-yêu-cầu-môi-trường--cài-đặt-toolchain)
3. [Bắt Đầu Nhanh (Clone, Chạy, Test & Build APK)](#3-bắt-đầu-nhanh-clone-chạy-test--build-apk)
4. [Chạy Kiểm Thử & Build Hàng Loạt](#4-chạy-kiểm-thử--build-hàng-loạt)
5. [Kiến Trúc Chi Tiết & Điểm Mở Rộng Cho Từng Lab (Lab 1 → Lab 9)](#5-kiến-trúc-chi-tiết--điểm-mở-rộng-cho-từng-lab-lab-1--lab-9)
6. [Quy Chuẩn Code & Kiểm Thử (Coding & Testing Conventions)](#6-quy-chuẩn-code--kiểm-thử-coding--testing-conventions)
7. [Xử Lý Lỗi Thường Gặp (Troubleshooting & Gotchas)](#7-xử-lý-lỗi-thường-gặp-troubleshooting--gotchas)
8. [Hướng Dẫn Tạo Tiếp Lab 10+ / Team Project](#8-hướng-dẫn-tạo-tiếp-lab-10--team-project)
9. [Ảnh Chụp Tổng Quan, Video Demo & Báo Cáo](#9-ảnh-chụp-tổng-quan-video-demo--báo-cáo)

---

## 1. Cấu Trúc Kho Mã Nguồn

```text
flutter-labs-1-to-9/
├── 01_Source_Code/                 # 9 dự án Flutter độc lập (sạch build/ & .dart_tool/)
│   ├── lab1_i_am_rich/             # Lab 1: Scaffold, AppBar, AssetImage
│   ├── lab2_mi_card/               # Lab 2: Layout Card, GoogleFonts, Clipboard + SnackBar
│   ├── lab3_dicee/                 # Lab 3: StatefulWidget, setState, Random xúc xắc
│   ├── lab4_magic_8_ball/          # Lab 4: Challenge 1 - Magic 8 Ball + AnimatedSwitcher
│   ├── lab5_xylophone/             # Lab 5: audioplayers + 7 nốt WAV thật (C4–B4)
│   ├── lab6_quizzler/              # Lab 6: OOP (Question, QuizBrain) + AlertDialog
│   ├── lab7_destini/               # Lab 7: Boss Challenge 2 - StoryBrain 6 node + Visibility
│   ├── lab8_bmi_calculator/        # Lab 8: Custom theme, SliderTheme, Navigator 2 màn hình
│   └── lab9_clima/                 # Lab 9: Async/Await, Geolocator, Open-Meteo / OWM Live API
├── 02_Videos_Demo/                 # 9 video MP4 riêng biệt quay từ Android 15 ADB (1080×2400)
├── 03_Screenshots/                 # 15 ảnh chụp đa màn hình thực tế + 00_qa_overview_9_labs.png
├── 04_Bao_Cao_Mo_Ta/               # Báo cáo mô tả tiếng Việt (.docx, .pdf, .md)
├── .gitignore
└── README.md
```

> **Ghi chú theo giáo trình:** Hai cột mốc `Team project` (sau Lab 2) và `Team project (c)` (sau Lab 4) là điểm checkpoint bài tập nhóm trên lịch học; toàn bộ 9 ứng dụng thực hành chính thức là **Lab 1 đến Lab 9**.

---

## 2. Yêu Cầu Môi Trường & Cài Đặt Toolchain

| Thành phần | Phiên bản đã kiểm chứng | Ghi chú cài đặt |
| :--- | :--- | :--- |
| **Flutter SDK** | `3.50.2` (`channel stable`) | Khuyến nghị `>= 3.50.0` |
| **Dart SDK** | `^3.14.2` | Đi kèm Flutter `3.50.2` |
| **Java JDK** | **JDK 17** (Microsoft OpenJDK 17) | Bắt buộc đặt `JAVA_HOME` trỏ đúng thư mục JDK 17 |
| **Android SDK** | `platforms;android-36`, `build-tools;36.0.0` | Khớp `flutter.compileSdkVersion` trong Flutter 3.50.2 |
| **Thiết bị chạy thử** | Android Emulator API 35 (`1080×2400`) hoặc máy thật / Chrome | Bật USB Debugging nếu chạy máy thật |

### Kiểm tra môi trường sau khi cài

```powershell
flutter --version
flutter doctor -v
adb devices
```

Nếu thiếu `android-36` trên máy mới:

```powershell
sdkmanager "platforms;android-36" "build-tools;36.0.0"
```

---

## 3. Bắt Đầu Nhanh (Clone, Chạy, Test & Build APK)

### Bước 1: Clone repository

```bash
git clone https://github.com/NMHoangDev/flutter-labs-1-to-9.git
cd flutter-labs-1-to-9
```

### Bước 2: Chạy bất kỳ Lab nào

Mỗi thư mục trong `01_Source_Code/` là **một dự án Flutter độc lập**. Để mở và chạy một Lab (ví dụ `lab8_bmi_calculator`):

```bash
cd 01_Source_Code/lab8_bmi_calculator
flutter pub get
flutter analyze
flutter test
flutter run
```

### Bước 3: Build APK Release & cài đặt trực tiếp lên ADB

```bash
flutter build apk --release
adb install -r build/app/outputs/flutter-apk/app-release.apk
adb shell am start -n com.flutterlabs.lab8_bmi_calculator/.MainActivity
```

### Cấu hình riêng cho Lab 9 (`Clima` — Live Web Data)

- **Chế độ mặc định (Zero-Config):** Dùng **Open-Meteo Geocoding + Forecast API** miễn phí, không cần API key, có sẵn CORS trên Web và chạy mượt ngay trên Android/Chrome.
- **Chế độ OpenWeatherMap (Tùy chọn):** Truyền key qua `--dart-define`:
  ```bash
  flutter run --dart-define=OWM_API_KEY=your_openweathermap_api_key
  ```
- **Giả lập GPS trên Android Emulator (ADB):**
  ```bash
  adb emu geo fix 108.2022 16.0544
  adb shell pm grant com.flutterlabs.lab9_clima android.permission.ACCESS_COARSE_LOCATION
  adb shell pm grant com.flutterlabs.lab9_clima android.permission.ACCESS_FINE_LOCATION
  ```

---

## 4. Chạy Kiểm Thử & Build Hàng Loạt

### Windows (PowerShell)

```powershell
$labs = Get-ChildItem "01_Source_Code" -Directory | Sort-Object Name
foreach ($lab in $labs) {
  Write-Host "=== $($lab.Name) ===" -ForegroundColor Cyan
  Push-Location $lab.FullName
  flutter pub get; if ($LASTEXITCODE -ne 0) { Pop-Location; exit 1 }
  flutter analyze; if ($LASTEXITCODE -ne 0) { Pop-Location; exit 1 }
  flutter test;    if ($LASTEXITCODE -ne 0) { Pop-Location; exit 1 }
  Pop-Location
}
Write-Host "ALL 9 LABS PASSED!" -ForegroundColor Green
```

### macOS / Linux (Bash)

```bash
for dir in 01_Source_Code/lab*/; do
  echo "=== $dir ==="
  (cd "$dir" && flutter pub get && flutter analyze && flutter test) || exit 1
done
echo "ALL 9 LABS PASSED!"
```

---

## 5. Kiến Trúc Chi Tiết & Điểm Mở Rộng Cho Từng Lab (Lab 1 → Lab 9)

| Lab | Thư mục & Package ID | Tệp chính (`lib/`) | Dependencies & Assets | Điểm mở rộng khi code tiếp |
| :---: | :--- | :--- | :--- | :--- |
| **Lab 1** | `lab1_i_am_rich`<br/>`com.flutterlabs.lab1_i_am_rich` | `lib/main.dart` (`IAmRichApp`) | `material_ui`, `diamond.png` | Thay `diamond.png`, đổi theme màu `Scaffold`/`AppBar`, thêm nút tương tác |
| **Lab 2** | `lab2_mi_card`<br/>`com.flutterlabs.lab2_mi_card` | `lib/main.dart` (`MiCardApp`, `MiCardScreen`) | `google_fonts: ^6.2.1`, `avatar.png` | Đổi thông tin cá nhân, thêm thẻ LinkedIn/GitHub hoặc `url_launcher` gọi điện/mở mail |
| **Lab 3** | `lab3_dicee`<br/>`com.flutterlabs.lab3_dicee` | `lib/main.dart` (`DiceeApp`, `DicePage`) | `dart:math`, `dice1.png`..`dice6.png` | Thêm animation xoay xúc xắc, chế độ tung 3 xúc xắc hoặc lịch sử điểm |
| **Lab 4** | `lab4_magic_8_ball`<br/>`com.flutterlabs.lab4_magic_8_ball` | `lib/main.dart` (`Magic8BallApp`, `BallPage`, `Ball`) | `AnimatedSwitcher`, `ball1.png`..`ball5.png` | Thêm cảm biến lắc (`sensors_plus`), bộ câu trả lời tùy biến hoặc âm thanh |
| **Lab 5** | `lab5_xylophone`<br/>`com.flutterlabs.lab5_xylophone` | `lib/main.dart` (`XylophoneApp`) | `audioplayers: ^6.1.0`, `note1.wav`..`note7.wav` | Thêm quãng 8 tiếp theo (`note8.wav`+), ghi âm giai điệu hoặc phát tự động bài mẫu |
| **Lab 6** | `lab6_quizzler`<br/>`com.flutterlabs.lab6_quizzler` | `lib/main.dart`, `lib/question.dart`, `lib/quiz_brain.dart` | Modular OOP Dart | Thêm câu hỏi vào `QuizBrain._questionBank`, trộn câu hỏi (`shuffle`) hoặc tải JSON từ API |
| **Lab 7** | `lab7_destini`<br/>`com.flutterlabs.lab7_destini` | `lib/main.dart`, `lib/story.dart`, `lib/story_brain.dart` | `Visibility`, `background.png` | Mở rộng đồ thị nút truyện trong `StoryBrain._storyData` và ánh xạ chuyển nhánh trong `nextStory()` |
| **Lab 8** | `lab8_bmi_calculator`<br/>`com.flutterlabs.lab8_bmi_calculator` | `lib/main.dart`, `lib/constants.dart`, `lib/calculator_brain.dart`, `lib/components/*`, `lib/screens/{input_page.dart,results_page.dart}` | `font_awesome_flutter: ^11.0.0` | Thêm chỉ số BMR/TDEE vào `CalculatorBrain`, lưu lịch sử BMI cục bộ (`shared_preferences`) |
| **Lab 9** | `lab9_clima`<br/>`com.flutterlabs.lab9_clima` | `lib/main.dart`, `lib/utilities/constants.dart`, `lib/services/{location.dart,networking.dart,weather.dart}`, `lib/screens/{loading_screen.dart,location_screen.dart,city_screen.dart}` | `http: ^1.2.2`, `geolocator: ^13.0.2`, `flutter_spinkit: ^5.2.1`, 2 ảnh nền | Thêm dự báo 7 ngày (`daily=...`) vào `WeatherModel._fetchOpenMeteoWeather`, chuyển đổi °C/°F |

---

## 6. Quy Chuẩn Code & Kiểm Thử (Coding & Testing Conventions)

1. **Import Material đúng chuẩn Flutter 3.50+**: Toàn bộ mã nguồn dùng `import 'package:material_ui/material_ui.dart';` (khai báo `material_ui: ^1.1.0` trong `pubspec.yaml`), tránh warning deprecated của `package:flutter/material.dart`.
2. **Định danh & Kiểu Dart**: Tuân thủ Effective Dart (`UpperCamelCase` cho class/enum, `lowerCamelCase` cho biến/hàm, `lowercase_with_underscores` cho file).
3. **Widget Keys cho Automated Testing**: Các nút/card tương tác đều gắn `Key(...)` rõ ràng (`left_dice_btn`, `magic_ball_btn`, `xylophone_key_1`..`7`, `true_btn`, `false_btn`, `calculate_btn`, `city_input`, `get_weather_btn`...) giúp viết tiếp integration test rất nhanh.
4. **Dependency Injection dễ test**:
   - `DicePage({this.random})`, `Ball({this.random})` nhận `Random` cố định trong test.
   - `XylophoneApp({this.onPlayNote})` nhận callback mock để test không phụ thuộc audio plugin.
   - `WeatherModel({this.client, this.location})` & `NetworkHelper(url, {client})` nhận `MockClient` từ `package:http/testing.dart`.

---

## 7. Xử Lý Lỗi Thường Gặp (Troubleshooting & Gotchas)

| Vấn đề gặp phải | Nguyên nhân gốc | Cách khắc phục đã áp dụng sẵn |
| :--- | :--- | :--- |
| `info - 'package:flutter/material.dart' is deprecated` khi `flutter analyze` | Flutter `>= 3.47` chuyển Material sang package `material_ui` | Đã chuyển toàn bộ import sang `package:material_ui/material_ui.dart` |
| `Error: 'IconData' can't be extended` trong `font_awesome_flutter 10.x` | Dart `3.14` khóa `IconData` là `final class` | Lab 8 dùng `font_awesome_flutter: ^11.0.0`, truyền `FaIconData` và hiển thị qua `FaIcon(...)` |
| Gradle báo `Could not close incremental caches` trên `:audioplayers_android:compileReleaseKotlin` (Windows) | File lock cache tăng dần của Kotlin compiler trên Windows | Đã thêm `kotlin.incremental=false` vào `01_Source_Code/lab5_xylophone/android/gradle.properties` |
| Gradle báo `JAVA_HOME is set to an invalid directory` | Biến môi trường cũ trỏ sai JDK | Cài JDK 17 và trỏ `JAVA_HOME` tới đúng thư mục JDK 17 (chạy `flutter config --jdk-dir="..."`) |
| `flutter test` ở Lab 2 không hiện `SnackBar` hoặc lỗi tải font | `GoogleFonts` gọi HTTP trong test; `Clipboard.setData` đợi channel và `pumpAndSettle()` chạy quá 2s thời lượng SnackBar | Đặt `GoogleFonts.config.allowRuntimeFetching = false`, mock `SystemChannels.platform`, dùng `pump(Duration(milliseconds: 300))` |

---

## 8. Hướng Dẫn Tạo Tiếp Lab 10+ / Team Project

Để thêm một bài Lab mới (ví dụ `lab10_flash_chat`) giữ nguyên chuẩn của repo này:

```powershell
cd 01_Source_Code
flutter create --platforms=android,web --org com.flutterlabs --project-name lab10_flash_chat lab10_flash_chat
```

1. Kiểm tra `pubspec.yaml` có `material_ui: ^1.1.0` và `environment: sdk: ^3.14.2`.
2. Cập nhật `android/app/src/main/AndroidManifest.xml` đặt `android:label="Lab 10: ..."` và thêm các quyền cần thiết.
3. Tạo file `README.md` riêng trong `01_Source_Code/lab10_flash_chat/` và viết test trong `test/widget_test.dart`.
4. Chạy `flutter analyze && flutter test` đạt 0 lỗi trước khi commit.

---

## 9. Ảnh Chụp Tổng Quan, Video Demo & Báo Cáo

### Ảnh tổng hợp 9 ứng dụng chạy thực tế trên Android 15 (ADB)

![QA Overview 9 Labs](03_Screenshots/00_qa_overview_9_labs.png)

### Danh sách Video Demo (`02_Videos_Demo/`) & Báo Cáo (`04_Bao_Cao_Mo_Ta/`)

- **Báo cáo mô tả chi tiết ứng dụng (tiếng Việt, kèm ảnh nhúng sẵn):**
  - [Bao_Cao_Mo_Ta_9_Labs_Flutter.pdf](04_Bao_Cao_Mo_Ta/Bao_Cao_Mo_Ta_9_Labs_Flutter.pdf)
  - [Bao_Cao_Mo_Ta_9_Labs_Flutter.docx](04_Bao_Cao_Mo_Ta/Bao_Cao_Mo_Ta_9_Labs_Flutter.docx)
  - [Bao_Cao_Mo_Ta_9_Labs_Flutter.md](04_Bao_Cao_Mo_Ta/Bao_Cao_Mo_Ta_9_Labs_Flutter.md)
- **Video Demo từng App (1080×2400, H.264 + AAC):**
  - [Lab 1: I Am Rich](02_Videos_Demo/lab1_i_am_rich_demo.mp4) • [Lab 2: MiCard](02_Videos_Demo/lab2_mi_card_demo.mp4) • [Lab 3: Dicee](02_Videos_Demo/lab3_dicee_demo.mp4)
  - [Lab 4: Magic 8 Ball](02_Videos_Demo/lab4_magic_8_ball_demo.mp4) • [Lab 5: Xylophone](02_Videos_Demo/lab5_xylophone_demo.mp4) • [Lab 6: Quizzler](02_Videos_Demo/lab6_quizzler_demo.mp4)
  - [Lab 7: Destini](02_Videos_Demo/lab7_destini_demo.mp4) • [Lab 8: BMI Calculator](02_Videos_Demo/lab8_bmi_calculator_demo.mp4) • [Lab 9: Clima](02_Videos_Demo/lab9_clima_demo.mp4)
