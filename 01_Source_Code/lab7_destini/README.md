# Lab 7: Boss Level Challenge 2 — Destini (`com.flutterlabs.lab7_destini`)

Ứng dụng kể chuyện rẽ nhánh tương tác với đồ thị 6 nút trạng thái và điều khiển hiển thị nút bấm bằng `Visibility`.

## Cấu trúc chính

- `lib/story.dart` — Lớp `Story({storyTitle, choice1, choice2})`.
- `lib/story_brain.dart` — `StoryBrain` quản lý 6 nút truyện (`0..5`), hàm chuyển nhánh `nextStory(int choiceNumber)`, `restart()`, và `buttonShouldBeVisible()` ẩn `Choice 2` ở các nhánh kết thúc (`3, 4, 5`).
- `lib/main.dart` — `Destini` → `StoryPage` phủ ảnh nền `assets/images/background.png` cùng nút `Choice 1` (`Key('choice1_btn')`) và `Choice 2` (`Key('choice2_btn')`).
- `test/widget_test.dart` — Kiểm thử toàn bộ các nhánh (`0→1→3`, `0→1→2→4`, `0→2→5`) và luồng Restart trên UI.

## Mở rộng tiếp

- Thêm các nút cốt truyện mới vào `StoryBrain._storyData` và cập nhật bảng chuyển trạng thái trong `nextStory()`.

## Lệnh chạy & kiểm thử

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
