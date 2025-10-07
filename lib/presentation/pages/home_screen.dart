import 'package:flutter/material.dart';
import 'package:weather_app/api/weather_api.dart';
import 'package:weather_app/models/weather.dart';
import 'package:weather_app/services/services.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _weatherServices = WeatherServices(OpenWeatherAPI.openWeatherAPIKey);
  Weather? _currentWeather;

  @override
  void initState() {
    super.initState();
    _fetchWeather();
  }

  Future<void> _fetchWeather() async {
    String cityName = await _weatherServices.getCityName();
    Weather weather = await _weatherServices.fetchWeather(cityName);
    setState(() {
      _currentWeather = weather;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _currentWeather != null
            ? Text(
                'Weather in ${_currentWeather!.cityName}: ${_currentWeather!.temperature.toString()}°C',
              )
            : const CircularProgressIndicator(),
      ),
    );
  }
}
