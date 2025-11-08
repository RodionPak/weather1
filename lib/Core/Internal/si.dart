import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import 'package:injectable/injectable.dart';

import 'package:talker/talker.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';
import 'package:weather1/Core/Internal/si.config.dart';

import '../../feature/home_page/data/api/home_page_api.dart';
import '../../feature/home_page/data/api/service/home_page_service_api.dart';


final getIt = GetIt.instance;

@InjectableInit(
  initializerName: r'$initGetIt',
  preferRelativeImports: true,
  asExtension: false,
)
void configureDependencies() => $initGetIt(getIt);

@module
abstract class RegisterModule {
  Dio get dio {
    Dio dio = Dio(
      BaseOptions(
        baseUrl: 'https://api.openweathermap.org/',
        connectTimeout: const Duration(seconds: 15),
      ),
    );

    dio.interceptors.add(TalkerDioLogger(talker: getIt<Talker>()));

    return dio;
  }

  @lazySingleton
  HomeApi homeApi() => HomeServiceApi(dio: dio);
}

