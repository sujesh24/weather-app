class Weather {
  final String cityName;
  final double temperature;
  final String main;
  final String description;
  final double humidity;
  final double windSpeed;
  final double visibility;

  const Weather({
    required this.cityName,
    required this.temperature,
    required this.main,
    required this.description,
    required this.humidity,
    required this.windSpeed,
    required this.visibility,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      cityName: json['name'],
      temperature: json['main']['temp'].toDouble(),
      main: json['weather'][0]['main'],
      description: json['weather'][0]['description'],
      humidity: json['main']['humidity'].toDouble(),
      windSpeed: json['wind']['speed'].toDouble(),
      visibility: json['visibility'].toDouble(),
    );
  }
}
