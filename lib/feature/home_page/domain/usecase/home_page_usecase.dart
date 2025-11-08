import 'package:injectable/injectable.dart';

import '../../data/models/weather_model.dart';
import '../entity/weather_data_entity.dart';
import '../repo/home_page_repo.dart';

@lazySingleton
class HomePageUseCase {
    final HomePageRepo homePageRepo;
     HomePageUseCase({required this.homePageRepo});

  Future<WeatherDataEntity> getCurrentWeatherData(String cityName) {
    return homePageRepo.getWeatherData(cityName);
  }

  Future<WeatherModel> getCurrentWeatherDataUseCase({
    required String latitude,
    required String longitude,
  }) {
    return homePageRepo.getCurrentWeatherData(
      latitude: latitude,
      longitude: longitude,
    );
  }
}
