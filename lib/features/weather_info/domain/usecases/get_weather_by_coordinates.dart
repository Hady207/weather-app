import 'package:injectable/injectable.dart';
import 'package:weather_app/core/common/entities/based_api_result/api_result_model.dart';
import 'package:weather_app/core/common/usecases/base_params_usecase.dart';
import 'package:weather_app/features/weather_info/domain/entities/weather_info.dart';
import 'package:weather_app/features/weather_info/domain/repositories/weather_repository.dart';
import 'package:weather_app/features/weather_info/utils/request_models/weather_by_coordinates_request.dart';

@injectable
class GetWeatherDataByCoordinates
    implements BaseParamsUseCase<WeatherInfoEntity?,  WeatherByCoordinatesRequestModel> {
  GetWeatherDataByCoordinates(this.weatherRepository);

  final WeatherRepository weatherRepository;

  @override
  Future<ApiResultModel<WeatherInfoEntity?>> call(
      WeatherByCoordinatesRequestModel? weatherByCoordinatesRequestModel) {
    return weatherRepository.getWeatherDataByCoordinates(
        weatherByCoordinatesRequestModel: weatherByCoordinatesRequestModel);
  }
}
