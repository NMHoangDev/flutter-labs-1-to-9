# Lab 8: BMI Calculator (`com.flutterlabs.lab8_bmi_calculator`)

Ứng dụng tính chỉ số BMI giao diện tối tùy biến, tách component tái sử dụng và điều hướng đa màn hình.

## Cấu trúc chính

- `lib/constants.dart` — Bảng màu (`kActiveCardColour`, `kInactiveCardColour`, `kBottomContainerColour`) và `TextStyle` dùng chung.
- `lib/calculator_brain.dart` — `CalculatorBrain({height, weight})` tính BMI và phân loại `OVERWEIGHT`, `NORMAL`, `UNDERWEIGHT`.
- `lib/components/` — `ReusableCard`, `IconContent`, `RoundIconButton`, `BottomButton` (dùng `FaIcon`/`FaIconData` của `font_awesome_flutter ^11.0.0`).
- `lib/screens/input_page.dart` & `results_page.dart` — Nhập giới tính, chiều cao (`Slider`), cân nặng, tuổi và chuyển sang màn kết quả qua `Navigator.push`.
- `test/widget_test.dart` — Unit test cho 3 ngưỡng BMI và Widget test điều hướng 2 màn hình.

## Lệnh chạy & kiểm thử

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
