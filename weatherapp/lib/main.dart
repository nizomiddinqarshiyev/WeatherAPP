import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:weatherapp/screen/home_screen.dart';
import 'screen/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: WeatherTest(),
//     );
//
//   }
// }
//
// class WeatherTest extends StatefulWidget {
//   @override
//   State<WeatherTest> createState() => _WeatherTestState();
// }
//
// class _WeatherTestState extends State<WeatherTest> {
//   final WeatherApi _api = WeatherApi();
//   WeatherModel? _weather;
//   bool isLoading = false;
//
//   Future<void> fetchWeather() async {
//     setState(() => isLoading = true);
//     try {
//       final weather = await _api.getWeatherByCity("Tashkent");
//       setState(() => _weather = weather);
//     } catch (e) {
//       print("Xatolik: $e");
//     } finally {
//       setState(() => isLoading = false);
//     }
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     fetchWeather();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Weather Test")),
//       body: Center(
//         child: isLoading
//             ? const CircularProgressIndicator()
//             : _weather == null
//             ? const Text("Ma'lumot topilmadi")
//             : Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text(_weather!.cityName,
//                 style: const TextStyle(
//                     fontSize: 28, fontWeight: FontWeight.bold)),
//             Text("${_weather!.temperature}°C",
//                 style: const TextStyle(fontSize: 22)),
//             Text("Shamol: ${_weather!.windSpeed} m/s"),
//             Text("Namlik: ${_weather!.humidity}%"),
//             Text("Holat: ${_weather!.mainCondition}"),
//           ],
//         ),
//       ),
//     );
//   }
// }
