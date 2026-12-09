import 'package:http/http.dart' as http;
import 'location.dart';
import 'networking.dart';

const String _owmApiKey = String.fromEnvironment('OWM_API_KEY');
const String _owmBaseUrl = 'https://api.openweathermap.org/data/2.5/weather';
const String _openMeteoForecastUrl = 'https://api.open-meteo.com/v1/forecast';
const String _openMeteoGeocodingUrl =
    'https://geocoding-api.open-meteo.com/v1/search';

class WeatherModel {
  WeatherModel({this.client, this.location});

  final http.Client? client;
  final Location? location;

  Future<Map<String, dynamic>?> getCityWeather(String cityName) async {
    final trimmed = cityName.trim();
    if (trimmed.isEmpty) return null;

    if (_owmApiKey.isNotEmpty) {
      final url =
          '$_owmBaseUrl?q=${Uri.encodeComponent(trimmed)}&appid=$_owmApiKey&units=metric';
      return NetworkHelper(url, client: client).getData();
    }

    final geoUrl =
        '$_openMeteoGeocodingUrl?name=${Uri.encodeComponent(trimmed)}&count=1&language=en&format=json';
    final geoData = await NetworkHelper(geoUrl, client: client).getData();
    final results = geoData?['results'];
    if (results is! List || results.isEmpty) {
      return null;
    }
    final first = results.first as Map<String, dynamic>;
    final lat = (first['latitude'] as num).toDouble();
    final lon = (first['longitude'] as num).toDouble();
    final resolvedName = (first['name'] as String?) ?? trimmed;

    return _fetchOpenMeteoWeather(lat, lon, resolvedName);
  }

  Future<Map<String, dynamic>?> getLocationWeather() async {
    final activeLocation = location ?? Location();
    if (location == null) {
      await activeLocation.getCurrentLocation();
    }

    if (_owmApiKey.isNotEmpty) {
      final url =
          '$_owmBaseUrl?lat=${activeLocation.latitude}&lon=${activeLocation.longitude}&appid=$_owmApiKey&units=metric';
      return NetworkHelper(url, client: client).getData();
    }

    final fallbackLabel =
        activeLocation.usedFallback ? 'Da Nang' : 'Current Location';
    return _fetchOpenMeteoWeather(
      activeLocation.latitude,
      activeLocation.longitude,
      fallbackLabel,
    );
  }

  Future<Map<String, dynamic>?> _fetchOpenMeteoWeather(
    double lat,
    double lon,
    String cityName,
  ) async {
    final forecastUrl =
        '$_openMeteoForecastUrl?latitude=$lat&longitude=$lon&current=temperature_2m,relative_humidity_2m,weather_code,wind_speed_10m';
    final data = await NetworkHelper(forecastUrl, client: client).getData();
    if (data == null || data['current'] is! Map<String, dynamic>) {
      return null;
    }

    final current = data['current'] as Map<String, dynamic>;
    final temp = (current['temperature_2m'] as num?)?.toDouble() ?? 0.0;
    final humidity = (current['relative_humidity_2m'] as num?)?.toInt() ?? 0;
    final wmoCode = (current['weather_code'] as num?)?.toInt() ?? 0;
    final windSpeed = (current['wind_speed_10m'] as num?)?.toDouble() ?? 0.0;

    return <String, dynamic>{
      'main': <String, dynamic>{
        'temp': temp,
        'humidity': humidity,
      },
      'weather': <Map<String, dynamic>>[
        <String, dynamic>{'id': mapWmoToConditionId(wmoCode)},
      ],
      'wind': <String, dynamic>{
        'speed': windSpeed,
      },
      'name': cityName,
    };
  }

  int mapWmoToConditionId(int wmoCode) {
    if (wmoCode == 0) return 800; // Clear sky
    if (wmoCode >= 1 && wmoCode <= 3) return 802; // Clouds
    if (wmoCode == 45 || wmoCode == 48) return 741; // Fog / Mist
    if (wmoCode >= 51 && wmoCode <= 57) return 300; // Drizzle
    if ((wmoCode >= 61 && wmoCode <= 67) || (wmoCode >= 80 && wmoCode <= 82)) {
      return 500; // Rain
    }
    if ((wmoCode >= 71 && wmoCode <= 77) || wmoCode == 85 || wmoCode == 86) {
      return 600; // Snow
    }
    if (wmoCode >= 95 && wmoCode <= 99) return 200; // Thunderstorm
    return 801;
  }

  String getWeatherIcon(int condition) {
    if (condition < 300) {
      return '🌩';
    } else if (condition < 400) {
      return '🌧';
    } else if (condition < 600) {
      return '☔️';
    } else if (condition < 700) {
      return '☃️';
    } else if (condition < 800) {
      return '🌫';
    } else if (condition == 800) {
      return '☀️';
    } else if (condition <= 804) {
      return '☁️';
    } else {
      return '🤷‍';
    }
  }

  String getMessage(int temp) {
    if (temp > 25) {
      return 'It\'s 🍦 time';
    } else if (temp > 20) {
      return 'Time for shorts and 👕';
    } else if (temp < 10) {
      return 'You\'ll need 🧣 and 🧤';
    } else {
      return 'Bring a 🧥 just in case';
    }
  }
}
