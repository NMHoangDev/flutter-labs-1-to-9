# BÁO CÁO MÔ TẢ ỨNG DỤNG — TRỌN BỘ 9 BÀI LAB FLUTTER (LAB 1 – LAB 9)

- **Sinh viên thực hiện**: Nguyễn Minh Hoàng (`NMHoangDev`)
- **Email**: `ngminhhoang0934@gmail.com`
- **Công nghệ & Môi trường**: Flutter `3.50.2` (stable) • Dart `3.14.2` • Kiểm thử & quay demo thực tế trên Android 15 (`Pixel_Android_15` / ADB `emulator-5554`)
- **Repository GitHub**: https://github.com/NMHoangDev/flutter-labs-1-to-9
- **Ghi chú giáo trình**: 2 cột mốc `Team project` (sau Lab 2) và `Team project (c)` (sau Lab 4) là điểm kiểm tra tiến độ nhóm trên lịch học; toàn bộ **9 ứng dụng thực hành Lab 1 → Lab 9** được xây dựng thành **9 dự án Flutter Android độc lập hoàn chỉnh**.

## 1. Bảng Tổng Hợp 9 Ứng Dụng Độc Lập

| Lab | Tên Ứng Dụng | Android Package ID | Kiểm thử tĩnh & Unit/Widget Test | Video Demo |
| :---: | :--- | :--- | :--- | :--- |
| **Lab 1** | Lab 1: I Am Rich | `com.flutterlabs.lab1_i_am_rich` | 1/1 Widget Test PASS • flutter analyze: 0 issues • Release APK & ADB PASS | `../02_Videos_Demo/lab1_i_am_rich_demo.mp4` |
| **Lab 2** | Lab 2: MiCard | `com.flutterlabs.lab2_mi_card` | 1/1 Widget Test PASS (mock Clipboard channel) • flutter analyze: 0 issues • ADB PASS | `../02_Videos_Demo/lab2_mi_card_demo.mp4` |
| **Lab 3** | Lab 3: Dicee | `com.flutterlabs.lab3_dicee` | 1/1 Widget Test PASS (deterministic Random) • flutter analyze: 0 issues • ADB PASS | `../02_Videos_Demo/lab3_dicee_demo.mp4` |
| **Lab 4** | Lab 4: Challenge 1 | `com.flutterlabs.lab4_magic_8_ball` | 1/1 Widget Test PASS • flutter analyze: 0 issues • ADB PASS | `../02_Videos_Demo/lab4_magic_8_ball_demo.mp4` |
| **Lab 5** | Lab 5: Xylophone | `com.flutterlabs.lab5_xylophone` | 1/1 Widget Test PASS (kiểm tra đủ 7 phím C..B) • flutter analyze: 0 issues • ADB PASS (thu âm thanh thật) | `../02_Videos_Demo/lab5_xylophone_demo.mp4` |
| **Lab 6** | Lab 6: Quizzler | `com.flutterlabs.lab6_quizzler` | 2/2 Unit & Widget Test PASS (duyệt đủ 13 câu & Restart) • flutter analyze: 0 issues • ADB PASS | `../02_Videos_Demo/lab6_quizzler_demo.mp4` |
| **Lab 7** | Lab 7: Boss Level Challenge 2 | `com.flutterlabs.lab7_destini` | 4/4 Unit & Widget Test PASS (mọi nhánh 0→1→3, 0→1→2→4, 0→2→5) • flutter analyze: 0 issues • ADB PASS | `../02_Videos_Demo/lab7_destini_demo.mp4` |
| **Lab 8** | Lab 8: BMI Calculator | `com.flutterlabs.lab8_bmi_calculator` | 4/4 Unit & Widget Test PASS • flutter analyze: 0 issues • ADB PASS | `../02_Videos_Demo/lab8_bmi_calculator_demo.mp4` |
| **Lab 9** | Lab 9: Clima | `com.flutterlabs.lab9_clima` | 4/4 Unit & Widget Test PASS (MockClient) + Live API HTTP 200 • flutter analyze: 0 issues • ADB PASS | `../02_Videos_Demo/lab9_clima_demo.mp4` |

## 2. Mô Tả Chi Tiết Từng Ứng Dụng

### Lab 1: I Am Rich — How to Create Flutter Apps From Scratch
- **Package ID**: `com.flutterlabs.lab1_i_am_rich`
- **Mục tiêu**: Làm quen cấu trúc dự án Flutter, MaterialApp, Scaffold, AppBar, Center, Padding và hiển thị tài nguyên ảnh cục bộ qua AssetImage.
- **Kiến trúc & Thành phần chính**: Widget gốc IAmRichApp (StatelessWidget) bọc MaterialApp → Scaffold màu nền blueGrey → AppBar tiêu đề 'I Am Rich' → Center/Image hiển thị assets/images/diamond.png (512×512 PNG).
- **Thư viện & Tài nguyên**: material_ui, cupertino_icons, asset cục bộ diamond.png
- **Kiểm thử**: 1/1 Widget Test PASS • flutter analyze: 0 issues • Release APK & ADB PASS
- **Video demo**: `02_Videos_Demo/lab1_i_am_rich_demo.mp4`

![Giao diện chính I Am Rich](../03_Screenshots/01_lab1_i_am_rich.png)

### Lab 2: MiCard — How to Build Beautiful UIs with Flutter Widgets
- **Package ID**: `com.flutterlabs.lab2_mi_card`
- **Mục tiêu**: Thiết kế danh thiếp cá nhân chuyên nghiệp bằng các layout widget cốt lõi (SafeArea, Column, CircleAvatar, Divider, Card, ListTile) và phông chữ tùy chỉnh.
- **Kiến trúc & Thành phần chính**: MiCardApp → MiCardScreen (StatelessWidget) kết hợp GoogleFonts (Pacifico & Source Sans 3), avatar tròn, thẻ số điện thoại & email có tương tác onTap sao chép Clipboard và bật SnackBar xác nhận.
- **Thư viện & Tài nguyên**: google_fonts ^6.2.1, flutter/services (Clipboard), avatar.png
- **Kiểm thử**: 1/1 Widget Test PASS (mock Clipboard channel) • flutter analyze: 0 issues • ADB PASS
- **Video demo**: `02_Videos_Demo/lab2_mi_card_demo.mp4`

![Danh thiếp MiCard & SnackBar sao chép](../03_Screenshots/02_lab2_mi_card.png)

### Lab 3: Dicee — Building Apps with State
- **Package ID**: `com.flutterlabs.lab3_dicee`
- **Mục tiêu**: Làm chủ StatefulWidget, setState() và bố cục phản hồi tỷ lệ bằng Row/Expanded để tung 2 viên xúc xắc ngẫu nhiên.
- **Kiến trúc & Thành phần chính**: DiceeApp → DicePage (StatefulWidget) quản lý trạng thái leftDiceNumber, rightDiceNumber, rollCount; hàm _changeDiceFace() dùng dart:math Random().nextInt(6)+1 cập nhật đồng thời cả hai mặt xúc xắc và bộ đếm tổng.
- **Thư viện & Tài nguyên**: dart:math (Random), bộ 6 ảnh dice1.png..dice6.png
- **Kiểm thử**: 1/1 Widget Test PASS (deterministic Random) • flutter analyze: 0 issues • ADB PASS
- **Video demo**: `02_Videos_Demo/lab3_dicee_demo.mp4`

![Tung xúc xắc ngẫu nhiên & thống kê](../03_Screenshots/03_lab3_dicee.png)

### Lab 4: Challenge 1 — Magic 8 Ball
- **Package ID**: `com.flutterlabs.lab4_magic_8_ball`
- **Mục tiêu**: Ứng dụng quản lý trạng thái StatefulWidget độc lập kết hợp hiệu ứng chuyển cảnh mượt mà AnimatedSwitcher.
- **Kiến trúc & Thành phần chính**: Magic8BallApp → BallPage → Ball (StatefulWidget) cập nhật ballNumber (1..5) và askCount mỗi lần chạm vào quả cầu số 8.
- **Thư viện & Tài nguyên**: dart:math (Random), AnimatedSwitcher, bộ 5 ảnh ball1.png..ball5.png
- **Kiểm thử**: 1/1 Widget Test PASS • flutter analyze: 0 issues • ADB PASS
- **Video demo**: `02_Videos_Demo/lab4_magic_8_ball_demo.mp4`

![Quả cầu dự đoán Magic 8 Ball](../03_Screenshots/04_lab4_magic_8_ball.png)

### Lab 5: Xylophone — Using Flutter and Dart Packages
- **Package ID**: `com.flutterlabs.lab5_xylophone`
- **Mục tiêu**: Tích hợp thư viện âm thanh pub.dev (audioplayers) và tái sử dụng hàm dựng giao diện _buildKey cho đàn 7 phím màu cầu vồng.
- **Kiến trúc & Thành phần chính**: XylophoneApp (StatefulWidget) quản lý vòng đời AudioPlayer, dựng 7 phím Expanded tương ứng 7 nốt Đô–Si (C4–B4) phát tệp âm thanh PCM WAV thật (note1.wav..note7.wav).
- **Thư viện & Tài nguyên**: audioplayers ^6.1.0, 7 tệp WAV tổng hợp chuẩn 44.1kHz
- **Kiểm thử**: 1/1 Widget Test PASS (kiểm tra đủ 7 phím C..B) • flutter analyze: 0 issues • ADB PASS (thu âm thanh thật)
- **Video demo**: `02_Videos_Demo/lab5_xylophone_demo.mp4`

![Đàn Xylophone 7 phím cầu vồng](../03_Screenshots/05_lab5_xylophone.png)

### Lab 6: Quizzler — Modularising & Organising Flutter Code
- **Package ID**: `com.flutterlabs.lab6_quizzler`
- **Mục tiêu**: Áp dụng lập trình hướng đối tượng (OOP) và tính đóng gói (Encapsulation) tách lớp dữ liệu Question và bộ não QuizBrain khỏi tầng giao diện.
- **Kiến trúc & Thành phần chính**: lib/question.dart (Question) + lib/quiz_brain.dart (QuizBrain chứa 13 câu hỏi chuẩn, điều hướng an toàn không vượt biên) + lib/main.dart (QuizPage hiển thị tiến độ, dãy icon scoreKeeper và hộp thoại AlertDialog tổng kết điểm kèm nút Restart).
- **Thư viện & Tài nguyên**: Modular OOP Dart, Material AlertDialog
- **Kiểm thử**: 2/2 Unit & Widget Test PASS (duyệt đủ 13 câu & Restart) • flutter analyze: 0 issues • ADB PASS
- **Video demo**: `02_Videos_Demo/lab6_quizzler_demo.mp4`

![Đang trả lời câu hỏi & ScoreKeeper](../03_Screenshots/06a_lab6_quizzler_quiz.png)

![Hộp thoại tổng kết điểm Finished!](../03_Screenshots/06b_lab6_quizzler_finished.png)

### Lab 7: Boss Level Challenge 2 — Destini
- **Package ID**: `com.flutterlabs.lab7_destini`
- **Mục tiêu**: Xây dựng game kể chuyện rẽ nhánh tương tác theo đồ thị trạng thái 6 nút (StoryBrain) và ẩn/hiện nút bấm có điều kiện với Visibility.
- **Kiến trúc & Thành phần chính**: lib/story.dart (Story) + lib/story_brain.dart (StoryBrain quản lý 6 node cốt truyện 0→1/2→3/4/5) + lib/main.dart (StoryPage phủ ảnh nền background.png và nút Choice 1 / Choice 2 tự ẩn ở nhánh kết thúc để hiện nút Restart).
- **Thư viện & Tài nguyên**: Modular OOP Dart, Visibility widget, background.png
- **Kiểm thử**: 4/4 Unit & Widget Test PASS (mọi nhánh 0→1→3, 0→1→2→4, 0→2→5) • flutter analyze: 0 issues • ADB PASS
- **Video demo**: `02_Videos_Demo/lab7_destini_demo.mp4`

![Màn mở đầu với 2 lựa chọn rẽ nhánh](../03_Screenshots/07a_lab7_destini_start.png)

![Nhánh kết thúc ẩn Choice 2 & Restart](../03_Screenshots/07b_lab7_destini_ending.png)

### Lab 8: BMI Calculator — Building Flutter UI for Intermediates
- **Package ID**: `com.flutterlabs.lab8_bmi_calculator`
- **Mục tiêu**: Làm chủ thiết kế Theme tối tùy biến, tách thành phần tái sử dụng (ReusableCard, IconContent, RoundIconButton, BottomButton), SliderTheme và điều hướng đa màn hình.
- **Kiến trúc & Thành phần chính**: Tách module constants.dart, calculator_brain.dart (tính BMI & phân loại UNDERWEIGHT/NORMAL/OVERWEIGHT), components/ và screens/ (InputPage → ResultsPage qua Navigator.push) kết hợp FittedBox chống tràn khung mọi kích thước màn hình.
- **Thư viện & Tài nguyên**: font_awesome_flutter ^11.0.0 (FaIcon/FaIconData), Navigator
- **Kiểm thử**: 4/4 Unit & Widget Test PASS • flutter analyze: 0 issues • ADB PASS
- **Video demo**: `02_Videos_Demo/lab8_bmi_calculator_demo.mp4`

![Màn nhập giới tính, chiều cao, cân nặng](../03_Screenshots/08a_lab8_bmi_input.png)

![Màn kết quả phân tích chỉ số BMI](../03_Screenshots/08b_lab8_bmi_result.png)

### Lab 9: Clima — Powering Your Flutter App with Live Web Data
- **Package ID**: `com.flutterlabs.lab9_clima`
- **Mục tiêu**: Lập trình bất đồng bộ (async/await), xin quyền & lấy tọa độ GPS (Geolocator), gọi REST API thời tiết trực tuyến (http) và giải mã JSON thời gian thực.
- **Kiến trúc & Thành phần chính**: services/location.dart (Geolocator + fallback Đà Nẵng an toàn), services/networking.dart (NetworkHelper timeout 10s), services/weather.dart (WeatherModel hỗ trợ mặc định Open-Meteo Geocoding + Forecast live không cần key và tùy chọn --dart-define=OWM_API_KEY), cùng 3 màn hình LoadingScreen → LocationScreen ⇄ CityScreen.
- **Thư viện & Tài nguyên**: http ^1.2.2, geolocator ^13.0.2, flutter_spinkit ^5.2.1
- **Kiểm thử**: 4/4 Unit & Widget Test PASS (MockClient) + Live API HTTP 200 • flutter analyze: 0 issues • ADB PASS
- **Video demo**: `02_Videos_Demo/lab9_clima_demo.mp4`

![Thời tiết thực tế Đà Nẵng qua GPS](../03_Screenshots/09a_lab9_clima_danang.png)

![Màn tìm kiếm thành phố CityScreen](../03_Screenshots/09b_lab9_clima_city_search.png)

![Kết quả thời tiết thực tế Hà Nội](../03_Screenshots/09c_lab9_clima_hanoi.png)
