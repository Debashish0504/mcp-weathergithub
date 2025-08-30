import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:weather_app/feature/data/model/forecast_model.dart';

import 'package:weather_app/feature/domain/usecase/getWeatherUseCase.dart';




class WeatherStatus extends ChangeNotifier {
  ForecastModel? _weather;
  final GetWeather _getWeather;
  bool _error = false;
  WeatherStatus(this._getWeather);



  ForecastModel? get weather => _weather;

  Future<void> fetchWeather(String cityName) async {
    try {
      final weather = await _getWeather.call(cityName);
      _weather = weather;
      notifyListeners(); // Notifies listeners (UI) that weather state has changed
    } catch (e) {
      print(e.toString());
      throw Exception('Failed to fetch weather data');

    }
  }


}

