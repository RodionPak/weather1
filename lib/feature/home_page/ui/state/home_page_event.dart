part of 'home_page_bloc.dart';

@immutable
sealed class HomePageEvent {
  const HomePageEvent();
}

class GetWeatherByCordEvent extends HomePageEvent {
  const GetWeatherByCordEvent();
}

class GetWeatherByCityNameEvent extends HomePageEvent {
  final String cityName;

  const GetWeatherByCityNameEvent({required this.cityName});
}
