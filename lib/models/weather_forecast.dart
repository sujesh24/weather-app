class WeatherForecast {
  final DateTime dateTime;
  final double temperature;
  final String main;
  const WeatherForecast({
    required this.dateTime,
    required this.temperature,
    required this.main,
  });

  factory WeatherForecast.fromJson(Map<String, dynamic> json) {
    return WeatherForecast(
      dateTime: DateTime.parse(json['dt_txt']),
      temperature: json['main']['temp'].toDouble(),
      main: json['weather'][0]['main'],
    );
  }
}
