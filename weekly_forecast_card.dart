import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class WeeklyForecastCard extends StatelessWidget {
  final List<dynamic> forecast;

  WeeklyForecastCard({required this.forecast});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      margin: EdgeInsets.only(top: 10),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: forecast.length,
        itemBuilder: (context, index) {
          final day = forecast[index];
          final date = DateTime.fromMillisecondsSinceEpoch(day['dt'] * 1000);
          final dayName = DateFormat('EEE').format(date); // Mon, Tue...

          final icon = day['weather'][0]['icon'];
          final minTemp = (day['temp']['min'] - 273.15).toStringAsFixed(0);
          final maxTemp = (day['temp']['max'] - 273.15).toStringAsFixed(0);

          return Container(
            width: 110,
            margin: EdgeInsets.symmetric(horizontal: 6),
            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.85),
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  dayName,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 6),
                Image.network(
                  "http://openweathermap.org/img/wn/$icon@2x.png",
                  height: 45,
                  fit: BoxFit.contain,
                ),
                SizedBox(height: 6),
                Text(
                  "$maxTemp°C / $minTemp°C",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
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
