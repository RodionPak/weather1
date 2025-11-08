import 'package:injectable/injectable.dart';

import '../../domain/entity/weather_data_entity.dart';
import '../../domain/repo/home_page_repo.dart';
import '../api/service/home_page_service_api.dart';
import '../models/weather_model.dart';

@LazySingleton(as: HomePageRepo)
class HomePageRepoImpl extends HomePageRepo {
  final HomeServiceApi serviceApi;

  HomePageRepoImpl({required this.serviceApi});

  @override
  Future<WeatherDataEntity> getWeatherData(String cityName) {
    return serviceApi.getWeatherData(cityName);
  }

  @override
  Future<WeatherModel> getCurrentWeatherData({
    required String latitude,
    required String longitude,
  }) {
    return serviceApi.getCurrentWeatherData(latitude, longitude);
  }
}
