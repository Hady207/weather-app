import 'package:weather_app/core/common/entities/based_api_result/api_result_model.dart';
import 'package:weather_app/core/common/usecases/base_params_usecase.dart';
import 'package:weather_app/features/weather_info/domain/entities/weather_info.dart';
import 'package:weather_app/features/weather_info/domain/repositories/weather_repository.dart';

class GetAllLocalWeather
    implements BaseParamsUseCase<List<WeatherInfoEntity?>?, NoParams> {
  GetAllLocalWeather(this.weatherRepository);

  final WeatherRepository weatherRepository;

  @override
  Future<ApiResultModel<List<WeatherInfoEntity?>?>> call(NoParams? params) {
    return weatherRepository.getAllLocalWeathers();
  }
}
