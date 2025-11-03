import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherApi {
  final String baseUrl = "https://api.openweathermap.org/data/2.5/weather";

  Future<WeatherModel> getWeatherByCity(String city) async {
    final apiKey = dotenv.env['API_KEY'];
    final url = Uri.parse('$baseUrl?q=$city&appid=$apiKey&units=metric');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return WeatherModel.fromJson(data);
    } else {
      throw Exception('API xatosi: ${response.statusCode}');
    }
  }
}
