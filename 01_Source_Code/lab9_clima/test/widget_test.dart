import 'dart:convert';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lab9_clima/screens/location_screen.dart';
import 'package:lab9_clima/services/location.dart';
import 'package:lab9_clima/services/weather.dart';

void main() {
  group('WeatherModel unit tests', () {
    test('Maps WMO codes, weather icons, and temperature messages', () {
      final weather = WeatherModel();
      expect(weather.mapWmoToConditionId(0), 800);
      expect(weather.mapWmoToConditionId(63), 500);
      expect(weather.mapWmoToConditionId(95), 200);

      expect(weather.getWeatherIcon(800), '☀️');
      expect(weather.getWeatherIcon(500), '☔️');
      expect(weather.getWeatherIcon(200), '🌩');

      expect(weather.getMessage(30), "It's 🍦 time");
      expect(weather.getMessage(22), 'Time for shorts and 👕');
      expect(weather.getMessage(5), "You'll need 🧣 and 🧤");
    });

    test('getCityWeather queries geocoding + forecast and normalizes payload', () async {
      final mockClient = MockClient((request) async {
        if (request.url.host == 'geocoding-api.open-meteo.com') {
          return http.Response(
            jsonEncode(<String, dynamic>{
              'results': <Map<String, dynamic>>[
                <String, dynamic>{
                  'name': 'Hanoi',
                  'latitude': 21.0285,
                  'longitude': 105.8542,
                },
              ],
            }),
            200,
          );
        }
        return http.Response(
          jsonEncode(<String, dynamic>{
            'current': <String, dynamic>{
              'temperature_2m': 27.4,
              'relative_humidity_2m': 72,
              'weather_code': 0,
              'wind_speed_10m': 11.5,
            },
          }),
          200,
        );
      });

      final weather = WeatherModel(client: mockClient);
      final data = await weather.getCityWeather('Hanoi');
      expect(data, isNotNull);
      expect(data!['name'], 'Hanoi');
      expect((data['main'] as Map<String, dynamic>)['temp'], 27.4);
      expect((data['main'] as Map<String, dynamic>)['humidity'], 72);
    });

    test('getLocationWeather uses Location fallback and normalizes forecast', () async {
      final mockClient = MockClient((request) async {
        return http.Response(
          jsonEncode(<String, dynamic>{
            'current': <String, dynamic>{
              'temperature_2m': 24.0,
              'relative_humidity_2m': 68,
              'weather_code': 2,
              'wind_speed_10m': 9.2,
            },
          }),
          200,
        );
      });

      final location = Location()..usedFallback = true;
      final weather = WeatherModel(client: mockClient, location: location);
      final data = await weather.getLocationWeather();
      expect(data, isNotNull);
      expect(data!['name'], 'Da Nang');
      expect((data['main'] as Map<String, dynamic>)['temp'], 24.0);
    });
  });

  testWidgets('Lab 9 Clima renders weather and updates after CityScreen search', (tester) async {
    final mockClient = MockClient((request) async {
      if (request.url.host == 'geocoding-api.open-meteo.com') {
        return http.Response(
          jsonEncode(<String, dynamic>{
            'results': <Map<String, dynamic>>[
              <String, dynamic>{
                'name': 'Tokyo',
                'latitude': 35.6762,
                'longitude': 139.6503,
              },
            ],
          }),
          200,
        );
      }
      return http.Response(
        jsonEncode(<String, dynamic>{
          'current': <String, dynamic>{
            'temperature_2m': 16.0,
            'relative_humidity_2m': 55,
            'weather_code': 61,
            'wind_speed_10m': 14.0,
          },
        }),
        200,
      );
    });

    final initialWeather = <String, dynamic>{
      'main': <String, dynamic>{'temp': 29.0, 'humidity': 70},
      'weather': <Map<String, dynamic>>[
        <String, dynamic>{'id': 800},
      ],
      'wind': <String, dynamic>{'speed': 10.0},
      'name': 'Da Nang',
    };

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData.dark(),
        home: LocationScreen(
          locationWeather: initialWeather,
          weatherModel: WeatherModel(client: mockClient),
        ),
      ),
    );

    expect(find.text('29°'), findsOneWidget);
    expect(find.textContaining('in Da Nang!'), findsOneWidget);

    await tester.tap(find.byKey(const Key('city_btn')));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('city_input')), 'Tokyo');
    await tester.tap(find.byKey(const Key('get_weather_btn')));
    await tester.pumpAndSettle();

    expect(find.text('16°'), findsOneWidget);
    expect(find.textContaining('in Tokyo!'), findsOneWidget);
  });
}
