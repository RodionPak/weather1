import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:geolocator/geolocator.dart';
import 'package:meta/meta.dart';
import 'package:dio/dio.dart';

import 'package:injectable/injectable.dart';

import '../../data/models/weather_model.dart';
import '../../domain/usecase/home_page_usecase.dart';

part 'home_page_event.dart';

part 'home_page_state.dart';



@lazySingleton
class HomePageBloc extends Bloc<HomePageEvent, HomePageState> {
  final HomePageUseCase homePageUseCase;

  HomePageBloc({required this.homePageUseCase}) : super(HomePageInitial()) {
    on<GetWeatherByCordEvent>(_onGetWeatherByCordEvent);
  }

  Future<void> _onGetWeatherByCordEvent(GetWeatherByCordEvent event, emit) async {
    emit(LoadingState());
    final Position? position = await _getLocator();
    final now = DateTime.now();
    final weatherModel = await homePageUseCase.getCurrentWeatherDataUseCase(
      latitude: position?.latitude.toString() ?? '',
      longitude: position?.longitude.toString() ?? '',
    );
    emit(HomePageSuccessLoadState(weatherModel: weatherModel, dateTime: now));
  }

  Future<Position?> _getLocator() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return null;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return null;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        await Geolocator.openAppSettings();
        return null;
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.best,
      );

      // ignore: avoid_print
      print('position:$position');
      return position;
    } on PermissionDeniedException {
      // Permission denied at platform level
      return null;
    } catch (_) {
      // Swallow other errors for now
      return null;
    }
  }
}

