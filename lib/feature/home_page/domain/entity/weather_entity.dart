import 'package:equatable/equatable.dart';

import 'weather_data_entity.dart';

class CoordEntity extends Equatable {
  final double lon;
  final double lat;

  CoordEntity({required this.lon, required this.lat});

  @override
  List<Object?> get props => [lon, lat];
}

class WeatherConditionEntity extends Equatable {
  final int id;
  final String main;
  final String description;
  final String icon;

  WeatherConditionEntity({
    required this.id,
    required this.main,
    required this.description,
    required this.icon,
  });

  @override
  List<Object?> get props => [id, main, description, icon];
}

class WindEntity extends Equatable {
  final double speed;
  final int deg;

  WindEntity({required this.speed, required this.deg});

  @override
  List<Object?> get props => [speed, deg];
}

class CloudsEntity extends Equatable {
  final int all;

  CloudsEntity({required this.all});

  @override
  List<Object?> get props => [all];
}

class SysEntity extends Equatable {
  final int type;
  final int id;
  final String country;
  final int sunrise;
  final int sunset;

  SysEntity({
    required this.type,
    required this.id,
    required this.country,
    required this.sunrise,
    required this.sunset,
  });

  @override
  List<Object?> get props => [type, id, country, sunrise, sunset];
}

class WeatherEntity extends Equatable {
  final CoordEntity coord;
  final List<WeatherConditionEntity> weather;
  final String base;
  final WeatherDataEntity main;
  final int visibility;
  final WindEntity wind;
  final CloudsEntity clouds;
  final int dt;
  final SysEntity sys;
  final int timezone;
  final int id;
  final String name;
  final int cod;

  WeatherEntity({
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
  });

  @override
  List<Object?> get props => [
    coord,
    weather,
    base,
    main,
    visibility,
    wind,
    clouds,
    dt,
    sys,
    timezone,
    id,
    name,
    cod,
  ];
}
