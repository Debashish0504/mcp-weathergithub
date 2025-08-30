import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/feature/data/repo_impl/weather_repo_impl.dart';
import 'package:weather_app/feature/domain/repository/weather_repository.dart';
import 'package:weather_app/feature/domain/usecase/getWeatherUseCase.dart';
import 'package:weather_app/feature/presentation/provider/weatherStatus_provider.dart';
import 'package:weather_app/feature/presentation/screens/weather_screen.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final weatherRepository = WeatherRepoImpl();
    final getWeather = GetWeather(weatherRepository);

    return ChangeNotifierProvider(
      create: (_) => WeatherStatus(getWeather),
      child: MaterialApp(
        title: 'Weather App',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        home: WeatherScreen(),
      ),
    );
  }
}
