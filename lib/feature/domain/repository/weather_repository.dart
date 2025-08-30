
import 'package:weather_app/feature/data/model/forecast_model.dart';
import 'package:weather_app/feature/data/repo_impl/weather_repo_impl.dart';

abstract class WeatherRepository {
  WeatherRepository(WeatherRepoImpl weatherApiProvider);

  Future<ForecastModel> getWeather(String cityName);
}