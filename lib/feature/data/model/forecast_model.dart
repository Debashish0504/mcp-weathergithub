import 'package:json_annotation/json_annotation.dart';
import 'package:weather_app/feature/data/model/cloud_model.dart';
import 'package:weather_app/feature/data/model/coord_model.dart';
import 'package:weather_app/feature/data/model/main_model.dart';
import 'package:weather_app/feature/data/model/sys_model.dart';
import 'package:weather_app/feature/data/model/weather_model.dart';
import 'package:weather_app/feature/data/model/wind_model.dart';
import 'package:weather_app/feature/domain/entity/forecast_entity.dart';


@JsonSerializable()


class ForecastModel {
  CoordModel? coord;
  List<WeatherModel>? weather;
  String? base;
  MainModel? main;
  int? visibility;
  WindModel? wind;
  CloudsModel? clouds;
  int? dt;
  SysModel? sys;
  int? timezone;
  int? id;
  String? name;
  int? cod;

  ForecastModel({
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

  factory ForecastModel.fromJson(Map<String, dynamic> json) {
    return ForecastModel(
      coord: json['coord'] != null ? CoordModel.fromJson(json['coord']) : null,
      weather: json['weather'] != null
          ? List<WeatherModel>.from(json['weather'].map((x) => WeatherModel.fromJson(x)))
          : null,
      base: json['base'],
      main: json['main'] != null ? MainModel.fromJson(json['main']) : null,
      visibility: json['visibility'],
      wind: json['wind'] != null ? WindModel.fromJson(json['wind']) : null,
      clouds: json['clouds'] != null ? CloudsModel.fromJson(json['clouds']) : null,
      dt: json['dt'],
      sys: json['sys'] != null ? SysModel.fromJson(json['sys']) : null,
      timezone: json['timezone'],
      id: json['id'],
      name: json['name'],
      cod: json['cod'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'coord': coord?.toJson(),
      'weather': weather?.map((x) => x.toJson()).toList(),
      'base': base,
      'main': main?.toJson(),
      'visibility': visibility,
      'wind': wind?.toJson(),
      'clouds': clouds?.toJson(),
      'dt': dt,
      'sys': sys?.toJson(),
      'timezone': timezone,
      'id': id,
      'name': name,
      'cod': cod,
    };
  }
}











