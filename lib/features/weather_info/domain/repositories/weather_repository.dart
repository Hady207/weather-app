import 'package:weather_app/core/common/entities/based_api_result/api_result_model.dart';
import 'package:weather_app/features/weather_info/domain/entities/weather_info.dart';
import 'package:weather_app/features/weather_info/utils/request_models/weather_by_coordinates_request.dart';

abstract class WeatherRepository {
  Future<ApiResultModel<WeatherInfoEntity?>> getWeatherDataByCoordinates(
      {WeatherByCoordinatesRequestModel? weatherByCoordinatesRequestModel});

  Future<ApiResultModel<WeatherInfoEntity?>> getWeatherDataByCity(
      {String? cityName});

  Future<ApiResultModel<List<WeatherInfoEntity?>?>> getAllLocalWeathers();
}
