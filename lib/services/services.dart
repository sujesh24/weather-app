import 'dart:convert';

import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:weather_app/models/weather.dart';
import 'package:http/http.dart' as http;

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
