import 'coord.dart';
import 'weather.dart';
import 'main_entity.dart';
import 'wind.dart';
import 'clouds.dart';
import 'sys.dart';


class ForecastEntity {

  final CoordEntity? coord;
  final List<WeatherEntity>? weather;
  final String? base;
  final MainEntity? main;
  final int? visibility;
  final WindEntity? wind;
  final CloudsEntity? clouds;
  final int? dt;
  final SysEntity? sys;
  final int? timezone;
  final int? id;
  final String? name;
  final int? cod;

  ForecastEntity({
    this.coord,
    this.weather,
    this.base,
    this.main,
    this.visibility,
    this.wind,
    this.clouds,
    this.dt,
    this.sys,
    this.timezone,
    this.id,
    this.name,
    this.cod,
  });
}











