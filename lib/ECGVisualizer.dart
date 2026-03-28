import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class ECGVisualizer extends StatelessWidget {
  final List<double> ecgData; // Your numerical input [0.1, 0.5, 0.2...]

  ECGVisualizer({required this.ecgData});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      padding: EdgeInsets.all(10),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(show: true, drawVerticalLine: true), // The "Medical Grid"
          titlesData: FlTitlesData(show: false), // Hide numbers on axis for a clean look
          borderData: FlBorderData(show: true, border: Border.all(color: Colors.red.withOpacity(0.2))),
          lineBarsData: [
            LineChartBarData(
              spots: ecgData.asMap().entries.map((e) {
                return FlSpot(e.key.toDouble(), e.value);
              }).toList(),
              isCurved: true,
              color: Colors.green, // Classic ECG color
              barWidth: 2,
              dotData: FlDotData(show: false), // Hide dots to keep only the line
            ),
          ],
        ),
      ),
    );
  }
}