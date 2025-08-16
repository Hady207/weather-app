class WeatherDescriptionEntity {
  final int id;
  final String main;
  final String description;
  final String icon;

  const WeatherDescriptionEntity(
      {required this.id,
      required this.main,
      required this.description,
      required this.icon});
}
