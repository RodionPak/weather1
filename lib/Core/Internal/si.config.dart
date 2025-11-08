// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../feature/home_page/data/api/home_page_api.dart' as _i673;
import '../../feature/home_page/data/api/service/home_page_service_api.dart'
    as _i827;
import '../../feature/home_page/data/repo/home_page_repo_impl.dart' as _i805;
import '../../feature/home_page/domain/repo/home_page_repo.dart' as _i850;
import '../../feature/home_page/domain/usecase/home_page_usecase.dart' as _i859;
import '../../feature/home_page/ui/state/home_page_bloc.dart' as _i937;
import 'si.dart' as _i1033;

// initializes the registration of main-scope dependencies inside of GetIt
_i174.GetIt $initGetIt(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) {
  final gh = _i526.GetItHelper(getIt, environment, environmentFilter);
  final registerModule = _$RegisterModule();
  gh.factory<_i361.Dio>(() => registerModule.dio);
  gh.lazySingleton<_i673.HomeApi>(() => registerModule.homeApi());
  gh.lazySingleton<_i827.HomeServiceApi>(
    () => _i827.HomeServiceApi(dio: gh<_i361.Dio>()),
  );
  gh.lazySingleton<_i850.HomePageRepo>(
    () => _i805.HomePageRepoImpl(serviceApi: gh<_i827.HomeServiceApi>()),
  );
  gh.lazySingleton<_i859.HomePageUseCase>(
    () => _i859.HomePageUseCase(homePageRepo: gh<_i850.HomePageRepo>()),
  );
  gh.lazySingleton<_i937.HomePageBloc>(
    () => _i937.HomePageBloc(homePageUseCase: gh<_i859.HomePageUseCase>()),
  );
  return getIt;
}

class _$RegisterModule extends _i1033.RegisterModule {}
