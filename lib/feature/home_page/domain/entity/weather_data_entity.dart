import 'package:equatable/equatable.dart';

class WeatherDataEntity extends Equatable {
  final int temp;

  final int pressure;
  final int humidity;
  final double tempMin;
  final double tempMax;

  WeatherDataEntity({
    required this.temp,
    required this.pressure,
    required this.humidity,
    required this.tempMin,
    required this.tempMax,
  });

  @override
  List<Object?> get props => [temp, pressure, humidity, tempMin, tempMax];
}
