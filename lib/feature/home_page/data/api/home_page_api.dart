


import '../models/weather_data_model.dart';
import '../models/weather_model.dart';


abstract class HomeApi {
  Future<WeatherDataModel> getWeatherData(String cityName);
  Future<WeatherModel> getCurrentWeatherData(String latitude, String longitude);
}
