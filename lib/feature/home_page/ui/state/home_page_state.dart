part of 'home_page_bloc.dart';

@immutable
sealed class HomePageState {
  const HomePageState();
}

final class HomePageInitial extends HomePageState {}
final class LoadingState extends HomePageState {


}

final class HomePageSuccessLoadState extends HomePageState {
  final WeatherModel weatherModel;
  final DateTime dateTime;
  const HomePageSuccessLoadState( {required this.dateTime,required this.weatherModel});
}
