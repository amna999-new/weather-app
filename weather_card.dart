import 'package:flutter/material.dart';

class WeatherCard extends StatelessWidget {
  final List<dynamic> forecast;

  WeatherCard({required this.forecast});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 130,
      margin: EdgeInsets.only(top: 16),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: forecast.length,
        itemBuilder: (context, index) {
          final hour = forecast[index];
          final time = hour['dt_txt'].split(' ')[1].substring(0, 5);
          final icon = hour['weather'][0]['icon'];
          final temp = (hour['main']['temp'] - 273.15).toStringAsFixed(1);

          return Container(
            width: 100,
            margin: EdgeInsets.symmetric(horizontal: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.85),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  time,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 6),
                Image.network(
                  "http://openweathermap.org/img/wn/$icon@2x.png",
                  height: 40,
                  fit: BoxFit.contain,
                ),
                SizedBox(height: 6),
                Text(
                  "$temp°C",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
