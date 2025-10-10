import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:weather_app/api/weather_api.dart';
import 'package:weather_app/core/theme.dart';
import 'package:weather_app/models/weather.dart';
import 'package:weather_app/presentation/widgets/detail.dart';
import 'package:weather_app/presentation/widgets/shimmer_loading.dart';
import 'package:weather_app/services/weather_services.dart';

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

  //fetch weather
  Future<void> _fetchWeather() async {
    try {
      String cityName = await _weatherServices.getCityName();
      print('City Name: $cityName');
      Weather weather = await _weatherServices.fetchWeather(cityName);
      print('Weather fetched: ${weather.cityName}');
      setState(() {
        _currentWeather = weather;
      });
    } catch (e) {
      print('Error fetching weather: $e');
    }
  }

  //show animation
  String getWeatherAnimation(String? weatherMainCondititon) {
    if (weatherMainCondititon == null) return 'assets/clear.json';
    switch (weatherMainCondititon.toLowerCase()) {
      case 'clear':
        return 'assets/clear.json';
      case 'clouds':
      case 'mist':
      case 'smoke':
      case 'haze':
      case 'dust':
      case 'fog':
        return 'assets/cloud.json';
      case 'rain':
      case 'drizzle':
        return 'assets/rain.json';
      case 'thunderstorm':
        return 'assets/storm.json';
      case 'snow':
        return 'assets/snow.json';

      default:
        return 'assets/clear.json';
    }
  }

  @override
  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: _currentWeather != null
          ? Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color.fromARGB(255, 255, 255, 255),
                    Color.fromARGB(255, 255, 176, 84),
                    Color.fromARGB(255, 255, 161, 78),
                    Color.fromARGB(255, 255, 176, 84),
                    Color.fromARGB(255, 255, 255, 255),
                  ],
                  stops: [0.0, 0.3, 0.55, 0.85, 1.0],
                ),
              ),
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 16,
                left: 16,
                right: 16,
                bottom: 16,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //top view
                  Text(
                    _currentWeather!.cityName,
                    style: AppTheme.lightTheme.textTheme.bodyMedium!.copyWith(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    DateFormat('EEE, MMM d').format(DateTime.now()),
                    style: AppTheme.lightTheme.textTheme.bodyMedium!.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 48),
                  //main view
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.transparent.withOpacity(0.03),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 30),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // animation
                            Lottie.asset(
                              getWeatherAnimation(_currentWeather!.main),
                              width: screenWidth * 0.3,
                              height: screenHeight * 0.3,
                            ),
                            Column(
                              children: [
                                //degree of temperature
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: _currentWeather!.temperature
                                            .toStringAsFixed(0),
                                        style: AppTheme
                                            .lightTheme
                                            .textTheme
                                            .bodyLarge!
                                            .copyWith(
                                              fontSize: 80,
                                              // fontWeight: FontWeight.bold,
                                            ),
                                      ),
                                      WidgetSpan(
                                        alignment: PlaceholderAlignment.top,
                                        child: Transform.translate(
                                          offset: const Offset(-2, -70),
                                          child: Text(
                                            '°C',
                                            style: TextStyle(fontSize: 24),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                //weather description
                                Text(
                                  _currentWeather!.main,
                                  style: AppTheme
                                      .lightTheme
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),
                  //bottom view info card
                  DetailWidget(
                    data:
                        'Humidity: ${_currentWeather!.humidity.toStringAsFixed(0)}%',
                    iconImage: 'assets/humidity.png',
                  ),
                  const SizedBox(height: 16),
                  DetailWidget(
                    data:
                        'Wind: ${_currentWeather!.windSpeed.toStringAsFixed(0)} km/h',
                    iconImage: 'assets/wind.png',
                  ),
                  const SizedBox(height: 16),
                  DetailWidget(
                    data:
                        'Visibility: ${_currentWeather!.visibility.toStringAsFixed(0)} m',
                    iconImage: 'assets/visibility.png',
                  ),
                ],
              ),
            )
          : const ShimmerLoading(),
    );
  }
}
