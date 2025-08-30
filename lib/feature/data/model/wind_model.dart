import 'package:json_annotation/json_annotation.dart';
import 'package:weather_app/feature/domain/entity/forecast_entity.dart';
import 'package:weather_app/feature/domain/entity/wind.dart';



class WindModel {
  double? speed;
  int? deg;

  WindModel({this.speed, this.deg});

  factory WindModel.fromJson(Map<String, dynamic> json) {
    return WindModel(
      speed: json['speed'],
      deg: json['deg'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'speed': speed,
      'deg': deg,
    };
  }
}
