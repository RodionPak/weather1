


import '../../data/models/weather_model.dart';
import '../entity/weather_data_entity.dart';

abstract class HomePageRepo {
  Future<WeatherDataEntity> getWeatherData(String cityName);
  Future<WeatherModel> getCurrentWeatherData({
    required String latitude,
    required String longitude,
  });
}
