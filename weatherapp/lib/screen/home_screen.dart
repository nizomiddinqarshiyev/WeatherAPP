import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../services/weather_api.dart';
import '../services/location_service.dart';
// import '../database/local_storage.dart';
import '../models/weather_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final WeatherApi _weatherApi = WeatherApi();
  final LocationService _locationService = LocationService();
  // final LocalStorage _localStorage = LocalStorage();

  WeatherModel? _weather;
  bool isLoading = false;
  String? error;

  @override
  void initState() {
    super.initState();
    _loadWeather();
  }

  Future<void> _loadWeather() async {
    setState(() {
      isLoading = true;
      error = null;
    });

    try {
      final position = await _locationService.getCurrentLocation();
      final weather = await _weatherApi.getWeatherByCity(
          "Tashkent"); // joylashuv orqali olish uchun kelgusida lat/lon bilan ham ishlaymiz

      // await _localStorage.saveWeather(weather);
      setState(() => _weather = weather);
    } catch (e) {
      // final cached = await _localStorage.getLastWeather();
      // if (cached != null) {
      //   setState(() => _weather = cached);
      // }
      error = e.toString();
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      appBar: AppBar(
        title: const Text('🌤 Weather App'),
        actions: [
          IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () {
                _loadWeather();
              })
        ],
      ),
      body: Center(
        child: isLoading
            ? const CircularProgressIndicator()
            : _weather == null
            ? Text(error ?? "Ma'lumot topilmadi")
            : Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _weather!.cityName,
              style: const TextStyle(
                  fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              "${_weather!.temperature.toStringAsFixed(1)} °C",
              style: const TextStyle(fontSize: 40),
            ),
            const SizedBox(height: 10),
            Text(
              _weather!.mainCondition,
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 10),
            Text("Namlik: ${_weather!.humidity}%"),
            Text("Shamol: ${_weather!.windSpeed} m/s"),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _loadWeather,
              icon: const Icon(Icons.refresh),
              label: const Text("Yangilash"),
            )
          ],
        ),
      ),
    );
  }
}
