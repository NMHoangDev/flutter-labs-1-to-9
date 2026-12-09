# Flutter Labs 1–9 — Trọn Bộ 9 Ứng Dụng Android Độc Lập (Kèm Video Demo ADB, Ảnh Chụp & Báo Cáo)

Bộ 9 bài Lab thực hành Flutter được phát triển thành **9 dự án Android độc lập hoàn toàn** (không gộp chung app), kiểm thử tự động `flutter analyze` (0 issues) + `flutter test` (100% PASS), cài đặt và quay video màn hình trực tiếp trên **Android 15 (ADB `emulator-5554`)**.

## Cấu Trúc Thư Mục Nộp Bài

- `01_Source_Code/` — Mã nguồn sạch của cả 9 dự án Flutter độc lập (`lab1_i_am_rich` → `lab9_clima`)
- `02_Videos_Demo/` — 9 video quay màn hình riêng từng app trên ADB (`1080×2400`, H.264 + âm thanh AAC)
- `03_Screenshots/` — Bộ 15 ảnh chụp màn hình Android đầy đủ mọi trạng thái (`00_qa_overview_9_labs.png` + từng màn hình `01`..`09c`)
- `04_Bao_Cao_Mo_Ta/` — Báo cáo mô tả chi tiết ứng dụng tiếng Việt ([DOCX](04_Bao_Cao_Mo_Ta/Bao_Cao_Mo_Ta_9_Labs_Flutter.docx) • [PDF](04_Bao_Cao_Mo_Ta/Bao_Cao_Mo_Ta_9_Labs_Flutter.pdf) • [Markdown](04_Bao_Cao_Mo_Ta/Bao_Cao_Mo_Ta_9_Labs_Flutter.md))

## Danh Sách 9 Bài Lab Theo Giáo Trình

| Lab | Tên Ứng Dụng | Package ID trên Android | Mô tả nhanh | Video Demo |
| :---: | :--- | :--- | :--- | :--- |
| **Lab 1** | **I Am Rich** | `com.flutterlabs.lab1_i_am_rich` | `Scaffold`, `AppBar`, `AssetImage` (`diamond.png`) | [lab1_i_am_rich_demo.mp4](02_Videos_Demo/lab1_i_am_rich_demo.mp4) |
| **Lab 2** | **MiCard** | `com.flutterlabs.lab2_mi_card` | Danh thiếp `CircleAvatar`, `GoogleFonts`, chạm thẻ sao chép Clipboard + SnackBar | [lab2_mi_card_demo.mp4](02_Videos_Demo/lab2_mi_card_demo.mp4) |
| *Mốc lớp* | *Team project* | — | *Cột mốc đồ án nhóm sau Lab 2 theo lịch học* | — |
| **Lab 3** | **Dicee** | `com.flutterlabs.lab3_dicee` | `StatefulWidget`, tung 2 xúc xắc ngẫu nhiên + đếm tổng & số lượt | [lab3_dicee_demo.mp4](02_Videos_Demo/lab3_dicee_demo.mp4) |
| **Lab 4** | **Magic 8 Ball** | `com.flutterlabs.lab4_magic_8_ball` | Challenge 1 — Quả cầu dự đoán với `AnimatedSwitcher` | [lab4_magic_8_ball_demo.mp4](02_Videos_Demo/lab4_magic_8_ball_demo.mp4) |
| *Mốc lớp* | *Team project (c)* | — | *Cột mốc đồ án nhóm sau Lab 4 theo lịch học* | — |
| **Lab 5** | **Xylophone** | `com.flutterlabs.lab5_xylophone` | `audioplayers`, đàn 7 phím màu cầu vồng phát 7 nốt WAV thật (C4–B4) | [lab5_xylophone_demo.mp4](02_Videos_Demo/lab5_xylophone_demo.mp4) |
| **Lab 6** | **Quizzler** | `com.flutterlabs.lab6_quizzler` | OOP (`Question`, `QuizBrain`), 13 câu hỏi, `scoreKeeper` & `AlertDialog` kết thúc | [lab6_quizzler_demo.mp4](02_Videos_Demo/lab6_quizzler_demo.mp4) |
| **Lab 7** | **Destini** | `com.flutterlabs.lab7_destini` | Boss Challenge 2 — Cốt truyện rẽ nhánh 6 node (`StoryBrain`) & `Visibility` | [lab7_destini_demo.mp4](02_Videos_Demo/lab7_destini_demo.mp4) |
| **Lab 8** | **BMI Calculator** | `com.flutterlabs.lab8_bmi_calculator` | `font_awesome_flutter`, `SliderTheme`, `CalculatorBrain`, `Navigator.push` | [lab8_bmi_calculator_demo.mp4](02_Videos_Demo/lab8_bmi_calculator_demo.mp4) |
| **Lab 9** | **Clima** | `com.flutterlabs.lab9_clima` | `http`, `geolocator`, `flutter_spinkit`, dữ liệu thời tiết live Open-Meteo (Đà Nẵng → tìm kiếm Hà Nội) | [lab9_clima_demo.mp4](02_Videos_Demo/lab9_clima_demo.mp4) |

## Ảnh Chụp Tổng Quan Trên Android 15 (ADB)

![QA Overview 9 Labs](03_Screenshots/00_qa_overview_9_labs.png)

## Hướng Dẫn Chạy Từng Ứng Dụng Từ Mã Nguồn

```powershell
cd 01_Source_Code/lab9_clima
flutter pub get
flutter analyze
flutter test
flutter run
```
