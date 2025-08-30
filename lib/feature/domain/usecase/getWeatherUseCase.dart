

import 'package:weather_app/feature/data/model/forecast_model.dart';

import 'package:weather_app/feature/domain/repository/weather_repository.dart';

class GetWeather {
  final WeatherRepository _repository;

  GetWeather(this._repository);

  Future<ForecastModel> call(String cityName) async {

    return _repository.getWeather(cityName);
  }
}
