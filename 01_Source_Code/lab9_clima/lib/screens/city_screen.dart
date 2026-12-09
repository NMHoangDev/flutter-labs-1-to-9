import 'package:material_ui/material_ui.dart';
import '../utilities/constants.dart';

class CityScreen extends StatefulWidget {
  const CityScreen({super.key});

  @override
  State<CityScreen> createState() => _CityScreenState();
}

class _CityScreenState extends State<CityScreen> {
  final TextEditingController _controller = TextEditingController();
  String cityName = '';

  static const List<String> _quickCities = <String>[
    'Da Nang',
    'Hanoi',
    'Ho Chi Minh City',
    'Tokyo',
    'London',
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submitCity([String? selected]) {
    final result = (selected ?? cityName).trim();
    if (result.isEmpty) return;
    Navigator.pop(context, result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/city_background.png'),
            fit: BoxFit.cover,
          ),
        ),
        constraints: const BoxConstraints.expand(),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: <Widget>[
                Align(
                  alignment: Alignment.topLeft,
                  child: TextButton(
                    key: const Key('back_btn'),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Icon(
                      Icons.arrow_back_ios,
                      size: 36.0,
                      color: Colors.white,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(20.0),
                  child: TextField(
                    key: const Key('city_input'),
                    controller: _controller,
                    style: const TextStyle(color: Colors.black),
                    decoration: kTextFieldInputDecoration,
                    onChanged: (value) {
                      cityName = value;
                    },
                    onSubmitted: (_) => _submitCity(),
                  ),
                ),
                TextButton(
                  key: const Key('get_weather_btn'),
                  onPressed: () => _submitCity(),
                  child: const Text(
                    'Get Weather',
                    style: kButtonTextStyle,
                  ),
                ),
                const SizedBox(height: 18.0),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Wrap(
                    spacing: 8.0,
                    runSpacing: 8.0,
                    alignment: WrapAlignment.center,
                    children: _quickCities
                        .map(
                          (city) => ActionChip(
                            label: Text(city),
                            onPressed: () => _submitCity(city),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
