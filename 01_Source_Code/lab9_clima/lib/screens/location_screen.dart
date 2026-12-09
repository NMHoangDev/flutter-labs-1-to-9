import 'package:material_ui/material_ui.dart';
import '../services/weather.dart';
import '../utilities/constants.dart';
import 'city_screen.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({
    super.key,
    required this.locationWeather,
    this.weatherModel,
  });

  final Map<String, dynamic>? locationWeather;
  final WeatherModel? weatherModel;

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  late final WeatherModel _weather = widget.weatherModel ?? WeatherModel();
  int temperature = 0;
  int humidity = 0;
  double windSpeed = 0.0;
  String weatherIcon = '🤷‍';
  String cityName = '';
  String weatherMessage = 'Unable to get weather data';
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    updateUI(widget.locationWeather);
  }

  void updateUI(Map<String, dynamic>? weatherData) {
    setState(() {
      if (weatherData == null) {
        temperature = 0;
        humidity = 0;
        windSpeed = 0.0;
        weatherIcon = 'Error';
        weatherMessage = 'Unable to get weather data';
        cityName = '';
        return;
      }

      final mainMap = weatherData['main'] as Map<String, dynamic>?;
      final tempNum = (mainMap?['temp'] as num?) ?? 0;
      temperature = tempNum.toInt();
      humidity = (mainMap?['humidity'] as num?)?.toInt() ?? 0;

      final windMap = weatherData['wind'] as Map<String, dynamic>?;
      windSpeed = (windMap?['speed'] as num?)?.toDouble() ?? 0.0;

      final weatherList = weatherData['weather'] as List<dynamic>?;
      final condition = (weatherList != null && weatherList.isNotEmpty)
          ? ((weatherList.first as Map<String, dynamic>)['id'] as int? ?? 800)
          : 800;

      weatherIcon = _weather.getWeatherIcon(condition);
      weatherMessage = _weather.getMessage(temperature);
      cityName = (weatherData['name'] as String?) ?? 'Unknown';
    });
  }

  Future<void> _refreshLocationWeather() async {
    setState(() => isLoading = true);
    final weatherData = await _weather.getLocationWeather();
    if (!mounted) return;
    setState(() => isLoading = false);
    updateUI(weatherData);
  }

  Future<void> _openCitySearch() async {
    final typedName = await Navigator.push<String>(
      context,
      MaterialPageRoute<String>(
        builder: (context) => const CityScreen(),
      ),
    );
    if (typedName != null && typedName.trim().isNotEmpty) {
      setState(() => isLoading = true);
      final weatherData = await _weather.getCityWeather(typedName);
      if (!mounted) return;
      setState(() => isLoading = false);
      updateUI(weatherData);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/images/location_background.png'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withValues(alpha: 0.35),
              BlendMode.darken,
            ),
          ),
        ),
        constraints: const BoxConstraints.expand(),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  TextButton(
                    key: const Key('gps_btn'),
                    onPressed: isLoading ? null : _refreshLocationWeather,
                    child: const Icon(
                      Icons.near_me,
                      size: 42.0,
                      color: Colors.white,
                    ),
                  ),
                  if (isLoading)
                    const SizedBox(
                      width: 24.0,
                      height: 24.0,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2.5,
                      ),
                    ),
                  TextButton(
                    key: const Key('city_btn'),
                    onPressed: isLoading ? null : _openCitySearch,
                    child: const Icon(
                      Icons.location_city,
                      size: 42.0,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(
                        children: <Widget>[
                          Text(
                            '$temperature°',
                            style: kTempTextStyle,
                          ),
                          const SizedBox(width: 12.0),
                          Text(
                            weatherIcon,
                            style: kConditionTextStyle,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12.0),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14.0,
                        vertical: 8.0,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      child: Text(
                        'Humidity: $humidity%  •  Wind: ${windSpeed.toStringAsFixed(1)} km/h',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15.0,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                  left: 18.0,
                  right: 18.0,
                  bottom: 24.0,
                ),
                child: Text(
                  cityName.isEmpty
                      ? weatherMessage
                      : '$weatherMessage in $cityName!',
                  textAlign: TextAlign.right,
                  style: kMessageTextStyle,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
