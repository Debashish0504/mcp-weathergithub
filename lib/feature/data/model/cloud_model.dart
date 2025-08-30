import 'package:json_annotation/json_annotation.dart';
import 'package:weather_app/feature/domain/entity/clouds.dart';
import 'package:weather_app/feature/domain/entity/forecast_entity.dart';

class CloudsModel {
  int? all;

  CloudsModel({this.all});

  factory CloudsModel.fromJson(Map<String, dynamic> json) {
    return CloudsModel(
      all: json['all'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'all': all,
    };
  }
}
