

import '../../domain/entity/weather_data_entity.dart';
// ignore_for_file: overridden_fields
class WeatherDataModel extends WeatherDataEntity {
  final int temp;

  @override
  final int pressure;
  @override
  final int humidity;

  @override
  final double tempMin;
  @override
  final double tempMax;

  WeatherDataModel({
    required this.temp,
    required this.pressure,
    required this.humidity,
    required this.tempMin,
    required this.tempMax,
  }) : super(
    temp: temp,
    pressure: pressure,
    humidity: humidity,
    tempMin: tempMin,
    tempMax: tempMax,
  );

  factory WeatherDataModel.fromJson(Map<String, dynamic> json) {
    final num tempRaw = json['temp'] as num;
    final num pressureRaw = json['pressure'] as num;
    final num humidityRaw = json['humidity'] as num;
    final num tempMinRaw = json['temp_min'] as num;
    final num tempMaxRaw = json['temp_max'] as num;

    return WeatherDataModel(
      temp: (tempRaw.toDouble() - 273.15).round(),
      pressure: pressureRaw.toInt(),
      humidity: humidityRaw.toInt(),
      tempMin: tempMinRaw.toDouble(),
      tempMax: tempMaxRaw.toDouble(),
    );
  }
}
