import 'package:emi_calculator/constants/app_sizes.dart';
import 'package:emi_calculator/utils/currency_formatter.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class PieChartCard extends StatelessWidget {
  final double principle;
  final double interest;

  const PieChartCard({
    super.key,
    required this.interest,
    required this.principle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radius),
      ),

      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Payment Breakdown",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 20),

            SizedBox(
              height: 220,
              child: PieChart(
                PieChartData(
                  sectionsSpace: 4,
                  centerSpaceRadius: 55,
                  startDegreeOffset: -90,

                  sections: [
                    PieChartSectionData(
                      value: principle,
                      color: Colors.blue,

                      title:
                          "${(principle / (principle + interest) * 100).toStringAsFixed(0)}%",

                      radius: 68,

                      titleStyle: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),

                    PieChartSectionData(
                      value: interest,
                      color: Colors.green,

                      title:
                          "${(interest / (principle + interest) * 100).toStringAsFixed(0)}%",

                      radius: 68,

                      titleStyle: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                const CircleAvatar(radius: 6, backgroundColor: Colors.blue),
                const SizedBox(width: 8),

                const Text('Principal'),
                const Spacer(),

                Text(CurrencyFormatter.format(principle)),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                const CircleAvatar(radius: 6, backgroundColor: Colors.green),

                const SizedBox(width: 8),
                const Text("Interest"),
                const Spacer(),
                Text(CurrencyFormatter.format(interest)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
