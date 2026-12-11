# Lab 9: Clima (`com.flutterlabs.lab9_clima`)

Ứng dụng thời tiết thời gian thực sử dụng lập trình bất đồng bộ (`async/await`), GPS (`geolocator`) và REST API (`http`).

## Cấu trúc chính

- `lib/services/location.dart` — `Location.getCurrentLocation()` lấy tọa độ GPS (có timeout 5s và fallback an toàn về Đà Nẵng `16.0544, 108.2022` khi không có GPS/quyền).
- `lib/services/networking.dart` — `NetworkHelper` gọi HTTP GET timeout 10s và parse JSON.
- `lib/services/weather.dart` — `WeatherModel` mặc định dùng **Open-Meteo Geocoding + Forecast API** live (không cần API key), hỗ trợ thêm OpenWeatherMap nếu truyền `--dart-define=OWM_API_KEY=...`.
- `lib/screens/` — `LoadingScreen` (`SpinKitDoubleBounce`) → `LocationScreen` ⇄ `CityScreen` (có ô nhập tên thành phố và chip chọn nhanh `Da Nang`, `Hanoi`, `Ho Chi Minh City`, `Tokyo`, `London`).
- `test/widget_test.dart` — Unit test `WeatherModel` và Widget test tìm kiếm thành phố bằng `MockClient`.

## Lệnh chạy & kiểm thử

```bash
flutter pub get
flutter analyze
flutter test
flutter run
# Hoặc dùng OpenWeatherMap API key:
flutter run --dart-define=OWM_API_KEY=your_key_here
```
