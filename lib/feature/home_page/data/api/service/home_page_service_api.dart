import 'package:dio/dio.dart' show Dio;
import 'package:injectable/injectable.dart';

import '../../../../../Core/network/api_key.dart';
import '../../models/weather_data_model.dart';
import '../../models/weather_model.dart';
import '../home_page_api.dart';


@lazySingleton
class HomeServiceApi extends HomeApi {
  final Dio dio;

  HomeServiceApi({required this.dio});

  @override
  Future<WeatherDataModel> getWeatherData(String cityName) async {
    final response = await dio.get(
      'data/2.5/weather?q=$cityName&appid=${ApiKey.apiKey}&lang=ru',
    );

    final data = WeatherDataModel.fromJson(response.data);
    return data;
  }

  @override
  Future<WeatherModel> getCurrentWeatherData(
      String latitude,
      String longitude,
      ) async {
    final response = await dio.get(
      'data/2.5/weather?lat=$latitude&lon=$longitude&appid=${ApiKey.apiKey}&lang=ru',
    );
    final data = WeatherModel.fromJson(response.data);
    return data;
  }
}
