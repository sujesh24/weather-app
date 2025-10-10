import 'dart:convert';

import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:weather_app/models/weather.dart';
import 'package:http/http.dart' as http;
import 'package:weather_app/models/weather_forecast.dart';

class WeatherServices {
  final String apiKey;
  WeatherServices(this.apiKey);
  //fetch the weather
  Future<Weather> fetchWeather(String cityName) async {
    final response = await http.get(
      Uri.parse(
        'https://api.openweathermap.org/data/2.5/weather?q=$cityName&appid=$apiKey&units=metric',
      ),
    );
    if (response.statusCode == 200) {
      return Weather.fromJson(
        Map<String, dynamic>.from(jsonDecode(response.body) as Map),
      );
    } else {
      throw Exception('Failed to load weather data');
    }
  }

  //fetch weather hourly{weather forecast}
  Future<List<WeatherForecast>> fetchWeatherHourly(String cityName) async {
    final response = await http.get(
      Uri.parse(
        'https://api.openweathermap.org/data/2.5/forecast?q=$cityName&appid=$apiKey&units=metric&cnt=8',
      ),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final List<dynamic> list = data['list'] as List<dynamic>;
      return list
          .map((item) => WeatherForecast.fromJson(item as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Failed to load weather data');
    }
  }

  //fetch the city name
  Future<String> getCityName() async {
    LocationPermission permission = await Geolocator.checkPermission();

    //permision asks
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    //fetch current location
    Position position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
    );

    //placemark
    List<Placemark> placemarks = await placemarkFromCoordinates(
      position.latitude,
      position.longitude,
    );

    String cityName = placemarks[0].locality ?? 'Unknown location';
    return cityName;
  }
}
