import 'package:injectable/injectable.dart';
import 'package:weather_app/core/common/entities/based_api_result/api_result_model.dart';
import 'package:weather_app/core/common/usecases/base_params_usecase.dart';
import 'package:weather_app/features/weather_info/domain/entities/weather_info.dart';
import 'package:weather_app/features/weather_info/domain/repositories/weather_repository.dart';

@injectable
class GetWeatherByCity
    implements BaseParamsUseCase<WeatherInfoEntity?, String> {
  final WeatherRepository weatherRepository;
  GetWeatherByCity(this.weatherRepository);

  @override
  Future<ApiResultModel<WeatherInfoEntity?>> call(String? cityName) {
    // TODO: implement call
    return weatherRepository.getWeatherDataByCity(cityName: cityName);
  }
}
