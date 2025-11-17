import 'package:flutter/material.dart';
import 'package:wheather_app/services/location_service.dart';
import 'package:wheather_app/services/weather_api_service.dart';
import 'package:wheather_app/widgets/weather_card.dart';
import 'package:wheather_app/widgets/weekly_forecast_card.dart';
import 'package:wheather_app/models/weather_model.dart';
import 'package:wheather_app/helpers/background_theme_helper.dart';
import 'package:wheather_app/helpers/favorite_helper.dart';

class HomeScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback toggleTheme;

  HomeScreen({required this.isDarkMode, required this.toggleTheme});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController cityController = TextEditingController();
  String city = "Karachi";
  WeatherModel? weather;
  List<dynamic>? hourlyForecast;
  List<dynamic>? weeklyForecast;
  bool isFavorite = false;
  bool _showWeather = false;

  @override
  void initState() {
    super.initState();
    getLocationWeather();
  }

  void getLocationWeather() async {
    setState(() {
      _showWeather = false;
    });

    final position = await LocationService.getCurrentLocation();
    if (position != null) {
      final data = await WeatherApiService.fetchWeatherByLocation(
        position.latitude,
        position.longitude,
      );
      if (data != null) {
        weather = WeatherModel.fromJson(data);
        city = weather!.cityName;
        hourlyForecast = await WeatherApiService.fetchHourlyForecast(city);
        weeklyForecast = await WeatherApiService.fetchWeeklyForecast(
            position.latitude, position.longitude);
        isFavorite = await FavoriteHelper.isFavorite(city);
      }

      setState(() {
        _showWeather = true;
      });
    } else {
      fetchAllWeather();
    }
  }

  void fetchAllWeather() async {
    setState(() {
      _showWeather = false;
    });

    final data = await WeatherApiService.fetchWeather(city);
    if (data != null) {
      weather = WeatherModel.fromJson(data);
      hourlyForecast = await WeatherApiService.fetchHourlyForecast(city);
      isFavorite = await FavoriteHelper.isFavorite(city);
    }

    setState(() {
      _showWeather = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final weatherMain = weather!.description.toLowerCase().contains("cloud")
        ? "clouds"
        : weather!.description.toLowerCase().contains("rain")
            ? "rain"
            : weather!.description.toLowerCase().contains("clear")
                ? "clear"
                : "clear";

    final bgColors = BackgroundThemeHelper.getGradient(weatherMain);

    return Scaffold(
      appBar: AppBar(
        title: Text("Weather App"),
        actions: [
          IconButton(
            icon: Icon(widget.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.toggleTheme,
          ),
          IconButton(
            icon: Icon(
              isFavorite ? Icons.star : Icons.star_border,
              color: Colors.yellowAccent,
            ),
            onPressed: () async {
              if (isFavorite) {
                await FavoriteHelper.removeFavorite(city);
              } else {
                await FavoriteHelper.addFavorite(city);
              }
              setState(() {
                isFavorite = !isFavorite;
              });
            },
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: bgColors,
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: TextField(
                controller: cityController,
                decoration: InputDecoration(
                  labelText: "Enter City",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  suffixIcon: IconButton(
                    icon: Icon(Icons.search),
                    onPressed: () {
                      setState(() {
                        city = cityController.text.isEmpty
                            ? "Karachi"
                            : cityController.text;
                        fetchAllWeather();
                      });
                    },
                  ),
                ),
              ),
            ),
            Expanded(
              child: weather == null
                  ? Center(child: CircularProgressIndicator())
                  : AnimatedOpacity(
                      duration: Duration(milliseconds: 800),
                      opacity: _showWeather ? 1.0 : 0.0,
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            Text(
                              "City: ${weather!.cityName}",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 10),
                            Image.network(
                              "http://openweathermap.org/img/wn/${weather!.icon}@2x.png",
                              height: 100,
                            ),
                            SizedBox(height: 10),
                            Text(
                              "Temperature: ${(weather!.temperature - 273.15).toStringAsFixed(2)} °C",
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              "Condition: ${weather!.description}",
                              style: TextStyle(
                                fontSize: 18,
                                fontStyle: FontStyle.italic,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 16),
                            if (hourlyForecast != null) ...[
                              Text(
                                "Next 6 Hours",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              WeatherCard(forecast: hourlyForecast!),
                            ],
                            if (weeklyForecast != null) ...[
                              SizedBox(height: 20),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16.0),
                                child: Text(
                                  "7-Day Forecast",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              WeeklyForecastCard(forecast: weeklyForecast!),
                            ],
                            SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
