import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class HourlyGraph extends StatelessWidget {
  final List<dynamic> forecast;

  const HourlyGraph({super.key, required this.forecast});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      padding: const EdgeInsets.all(16),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(show: true),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 40,
                getTitlesWidget: (value, meta) {
                  return Text(
                    '${value.toStringAsFixed(0)}°',
                    style: const TextStyle(fontSize: 10),
                  );
                },
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 1,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();
                  if (index >= 0 && index < forecast.length) {
                    final time = forecast[index]['dt_txt']
                        .split(' ')[1]
                        .substring(0, 5);
                    return SideTitleWidget(
                      axisSide: meta.axisSide,
                      child: Text(
                        time,
                        style: const TextStyle(fontSize: 10),
                      ),
                    );
                  } else {
                    return const SizedBox.shrink();
                  }
                },
              ),
            ),
            rightTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: List.generate(
                forecast.length,
                (i) => FlSpot(
                  i.toDouble(),
                  (forecast[i]['main']['temp'] - 273.15),
                ),
              ),
              isCurved: true,
              color: Colors.orange,
              barWidth: 3,
              dotData: FlDotData(show: false),
            )
          ],
        ),
      ),
    );
  }
}
