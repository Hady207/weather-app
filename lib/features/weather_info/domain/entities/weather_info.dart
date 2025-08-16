import 'package:equatable/equatable.dart';
import 'package:weather_app/features/weather_info/domain/entities/clouds.dart';
import 'package:weather_app/features/weather_info/domain/entities/main_weather_info.dart';
import 'package:weather_app/features/weather_info/domain/entities/sunset_sunrise.dart';
import 'package:weather_app/features/weather_info/domain/entities/weather_description.dart';
import 'package:weather_app/features/weather_info/domain/entities/weather_theme.dart';
import 'package:weather_app/features/weather_info/domain/entities/wind_info.dart';

class WeatherInfoEntity extends Equatable {
  final List<WeatherDescriptionEntity?>? weather;
  final MainWeatherInfoEntity? main;
  final String? visibility;
  final WindInfoEntity? wind;
  final CloudsEntity? clouds;
  final String? dt;
  final SunsetSunriseEntity? sys;
  final int? timezone;
  final int? id;
  final String? name;
  final WeatherThemeEntity? weatherTheme;

  const WeatherInfoEntity({
    this.weather,
    this.main,
    this.visibility,
    this.wind,
    this.clouds,
    this.dt,
    this.sys,
    this.timezone,
    this.id,
    this.name,
    this.weatherTheme,
  });

  @override
  List<Object?> get props => <Object?>[
        weather,
        main,
        visibility,
        wind,
        clouds,
        dt,
        sys,
        timezone,
        id,
        name,
        weatherTheme,
      ];
}
