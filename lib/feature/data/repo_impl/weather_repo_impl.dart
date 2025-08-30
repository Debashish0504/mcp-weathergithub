import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:weather_app/feature/data/model/forecast_model.dart';
import 'package:weather_app/feature/domain/repository/weather_repository.dart';

class WeatherRepoImpl implements WeatherRepository{
  static const String apiKey = '1f4e2e25e3b81b691e3639fc6b8bbc1b';
  static const String baseUrl =
      'https://api.openweathermap.org/data/2.5/weather';

  Future<ForecastModel> getWeather(String cityName) async {
    final response = await http.get(Uri.parse('$baseUrl?q=$cityName&appid=$apiKey&units=metric'));
    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      return ForecastModel.fromJson(jsonData);
    } else {
      throw Exception('Failed to load weather data');
    }
  }


}
