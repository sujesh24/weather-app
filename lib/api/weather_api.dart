import 'package:flutter_dotenv/flutter_dotenv.dart';

class OpenWeatherAPI {
  static String get openWeatherAPIKey =>
      dotenv.env['OPENWEATHER_API_KEY'] ?? '';
}
