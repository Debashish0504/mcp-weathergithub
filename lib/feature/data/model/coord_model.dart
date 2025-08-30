import 'package:json_annotation/json_annotation.dart';
import 'package:weather_app/feature/domain/entity/coord.dart';
import 'package:weather_app/feature/domain/entity/forecast_entity.dart';



class CoordModel {
  double? lon;
  double? lat;

  CoordModel({this.lon, this.lat});

  factory CoordModel.fromJson(Map<String, dynamic> json) {
    return CoordModel(
      lon: json['lon'],
      lat: json['lat'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lon': lon,
      'lat': lat,
    };
  }
}
