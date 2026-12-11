# Lab 6: Quizzler (`com.flutterlabs.lab6_quizzler`)

Ứng dụng trắc nghiệm Đúng/Sai áp dụng lập trình hướng đối tượng (OOP) và tính đóng gói dữ liệu.

## Cấu trúc chính

- `lib/question.dart` — Lớp mô hình bất biến `Question(questionText, questionAnswer)`.
- `lib/quiz_brain.dart` — Lớp `QuizBrain` đóng gói danh sách private 13 câu hỏi (`_questionBank`), cung cấp `nextQuestion()`, `getQuestionText()`, `getCorrectAnswer()`, `isFinished()`, `reset()`.
- `lib/main.dart` — `Quizzler` → `QuizPage` hiển thị tiến độ `Question X / 13`, nút `True` (`Key('true_btn')`), `False` (`Key('false_btn')`), dãy icon `scoreKeeper` và `AlertDialog` tổng kết điểm kèm nút `Restart`.
- `test/widget_test.dart` — Unit test cho `QuizBrain` + Widget test duyệt đủ 13 câu và Restart.

## Mở rộng tiếp

- Thêm câu hỏi vào `_questionBank` trong `lib/quiz_brain.dart`, hoặc tải bộ câu hỏi JSON từ API/OpenTDB.

## Lệnh chạy & kiểm thử

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
