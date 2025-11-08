




import 'package:weather1/feature/home_page/data/models/weather_data_model.dart';

import '../../domain/entity/weather_data_entity.dart';
import '../../domain/entity/weather_entity.dart';
// ignore_for_file: overridden_fields
class CoordModel extends CoordEntity {
  @override
  final double lon;
  @override
  final double lat;

  CoordModel({required this.lon, required this.lat})
      : super(lon: lon, lat: lat);

  factory CoordModel.fromJson(Map<String, dynamic> json) => CoordModel(
    lon: (json['lon'] as num).toDouble(),
    lat: (json['lat'] as num).toDouble(),
  );
}

class WeatherConditionModel extends WeatherConditionEntity {
  final int id;
  final String main;
  final String description;
  final String icon;

  WeatherConditionModel({
    required this.id,
    required this.main,
    required this.description,
    required this.icon,
  }) : super(id: id, main: main, description: description, icon: icon);

  factory WeatherConditionModel.fromJson(Map<String, dynamic> json) =>
      WeatherConditionModel(
        id: json['id'] as int,
        main: json['main'] as String,
        description: json['description'] as String,
        icon: json['icon'] as String,
      );
}

class WindModel extends WindEntity {
  final double speed;
  final int deg;

  WindModel({required this.speed, required this.deg})
      : super(speed: speed, deg: deg);

  factory WindModel.fromJson(Map<String, dynamic> json) => WindModel(
    speed: (json['speed'] as num).toDouble(),
    deg: json['deg'] as int,
  );
}

class CloudsModel extends CloudsEntity {
  final int all;

  CloudsModel({required this.all}) : super(all: all);

  factory CloudsModel.fromJson(Map<String, dynamic> json) =>
      CloudsModel(all: json['all'] as int);
}

class SysModel extends SysEntity {
  final int type;
  final int id;
  final String country;
  final int sunrise;
  final int sunset;

  SysModel({
    required this.type,
    required this.id,
    required this.country,
    required this.sunrise,
    required this.sunset,
  }) : super(
    type: type,
    id: id,
    country: country,
    sunrise: sunrise,
    sunset: sunset,
  );

  factory SysModel.fromJson(Map<String, dynamic> json) => SysModel(
    type: json['type'] as int,
    id: json['id'] as int,
    country: json['country'] as String,
    sunrise: json['sunrise'] as int,
    sunset: json['sunset'] as int,
  );
}

class WeatherModel extends WeatherEntity {
  final CoordModel coord;
  final List<WeatherConditionModel> weather;
  final String base;
  final WeatherDataModel main;
  final int visibility;
  final WindModel wind;
  final CloudsModel clouds;
  final int dt;
  final SysModel sys;
  final int timezone;
  final int id;
  final String name;
  final int cod;

  WeatherModel({
    required this.coord,
    required this.weather,
    required this.base,
    required this.main,
    required this.visibility,
    required this.wind,
    required this.clouds,
    required this.dt,
    required this.sys,
    required this.timezone,
    required this.id,
    required this.name,
    required this.cod,
  }) : super(
    coord: coord,
    weather: weather,
    base: base,
    main: main,
    visibility: visibility,
    wind: wind,
    clouds: clouds,
    dt: dt,
    sys: sys,
    timezone: timezone,
    id: id,
    name: name,
    cod: cod,
  );

  factory WeatherModel.fromJson(Map<String, dynamic> json) => WeatherModel(
    coord: CoordModel.fromJson(json['coord'] as Map<String, dynamic>),
    weather: (json['weather'] as List<dynamic>)
        .map((e) => WeatherConditionModel.fromJson(e as Map<String, dynamic>))
        .toList(),
    base: json['base'] as String,
    main: WeatherDataModel.fromJson(json['main'] as Map<String, dynamic>),
    visibility: json['visibility'] as int,
    wind: WindModel.fromJson(json['wind'] as Map<String, dynamic>),
    clouds: CloudsModel.fromJson(json['clouds'] as Map<String, dynamic>),
    dt: json['dt'] as int,
    sys: SysModel.fromJson(json['sys'] as Map<String, dynamic>),
    timezone: json['timezone'] as int,
    id: json['id'] as int,
    name: json['name'] as String,
    cod: json['cod'] as int,
  );
}
