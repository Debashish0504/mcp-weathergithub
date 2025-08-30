import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/feature/core/utils.dart';
import 'package:weather_app/feature/data/model/forecast_model.dart';
import 'package:weather_app/feature/presentation/provider/weatherStatus_provider.dart';

class WeatherScreen extends StatefulWidget {
  @override
  _WeatherScreenState createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final TextEditingController _searchController = TextEditingController();
  late final WeatherStatus weatherStatusProvider;

  @override
  void initState() {
    super.initState();
    weatherStatusProvider = Provider.of<WeatherStatus>(context, listen: false);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<WeatherStatus>(
        builder: (_, WeatherStatus weatherStatus, __) {
      final weather = weatherStatus.weather;

      return Scaffold(
        resizeToAvoidBottomInset: false,
        body: Container(
          decoration: BoxDecoration(
              gradient: getWeatherGradient(weather?.weather?[0].main?.toLowerCase())),
          child: Column(
            children: <Widget>[
              _buildSearchBar(),
              _buildSearchButton(context),
              _buildWeatherImage(weather),
              _buildTempWidget(weather),
            ],
          ),
        ),
      );
    });
  }

  Padding _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.only(top: 70.0, left: 20.0, right: 20.0),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Search a city by Name',
          prefixIcon: IconButton(
              onPressed: () async {
                await _fetchWeather(context, _searchController.text);
              },
              icon: const Icon(
                Icons.search,
                color: Colors.black,
              )),
          //suffixIcon: ,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
        ),
      ),
    );
  }

  ElevatedButton _buildSearchButton(BuildContext context) {
    return ElevatedButton(
        onPressed: () async {
          await _fetchWeather(context, _searchController.text);
        },
        child: Text('Search'));
  }

  LinearGradient getWeatherGradient(String? gradient) {
    switch (gradient) {
      case 'clouds':
        return const LinearGradient(
          colors: [Colors.black54, Colors.black],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case 'rain':
        return const LinearGradient(
          colors: [Colors.lightBlueAccent, Colors.white],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      default:
        return const LinearGradient(
          colors: [
            Colors.lightBlueAccent,
            Colors.lightBlue
          ], // Default gradient colors
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
    }
  }

  Widget _buildWeatherImage(ForecastModel? weather) {
    if (weather != null) {
      return Container(
        padding: const EdgeInsets.only(top: 70.0),
        child: Center(
          child: Image.asset(
            getImage(weather.weather?[0].main?.toLowerCase()),
            width: 100,
            height: 100,
          ),
        ),
      );
    }
    return const Center(
      child: Text(''),
    );
  }

  Widget _buildTempWidget(ForecastModel? weather) {
    return Visibility(
      visible: weather != null,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
                padding: const EdgeInsets.only(top: 30.0),
                child: Center(
                    child: Text(weather?.weather?[0].main ?? ' ',
                        style: TextStyle(
                          fontSize: 18.0,
                          color: getColors(weather?.weather?[0].main?.toLowerCase()),
                        )))),
            Container(
                padding: const EdgeInsets.only(top: 30.0),
                child: Center(
                    child: Text('${weather?.main?.temp?.round()}°',
                        style: TextStyle(
                          color: getColors(weather?.weather?[0].main?.toLowerCase()),
                          fontSize: 36.0,
                        )))),
            Container(
                padding: const EdgeInsets.only(top: 45.0),
                child: Center(
                    child: Text('${weather?.name}',
                        style: TextStyle(
                          color: getColors(weather?.weather?[0].main?.toLowerCase()),
                          fontSize: 56.0,
                        )))),

            Container(
                padding: const EdgeInsets.only(top: 30.0),
                child: Center(
                    child: Text(
                        'H:${weather?.main?.tempMax?.round()}°C / L:${weather?.main?.tempMin?.round()}°C',
                        style: TextStyle(
                          color: getColors(weather?.weather?[0].main?.toLowerCase()),
                          fontSize: 24.0,
                        )))),

            // Other UI elements based on weather data
          ],
        ),
      ),
    );
  }

  Color getColors(String? img) {
    switch (img) {
      case 'Clouds':
        return Colors.white;
      case 'rain':
        return Colors.black;
      default:
        return Colors.white;
    }
  }

  String getImage(String? img) {
    switch (img) {
      case 'clouds':
        return AppUtils.images[1];
      case 'rain':
        return AppUtils.images[2];
      case 'snow':
        return AppUtils.images[0];
    }

    return AppUtils.images[0];
  }

  Future<void> _fetchWeather(BuildContext context, String cityName) async {
    try {
      await weatherStatusProvider.fetchWeather(cityName);
    } catch (e) {
      final scaffold = ScaffoldMessenger.of(context);
      scaffold.showSnackBar(
        SnackBar(
          content: const Text('Please Enter a valid city name'),
          action: SnackBarAction(
              label: 'UNDO', onPressed: scaffold.hideCurrentSnackBar),
        ),
      );
    }
  }
}
