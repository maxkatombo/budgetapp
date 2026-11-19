import 'package:budgetapp/utils/constants/colors.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class ExpenseBarChart extends StatefulWidget {
  const ExpenseBarChart({super.key});

  @override
  State<ExpenseBarChart> createState() => _MyBarChartState();
}

class _MyBarChartState extends State<ExpenseBarChart> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      padding: const EdgeInsets.all(20),
      width: MediaQuery.of(context).size.width * 0.9,
      decoration: BoxDecoration(
        color: AppColors.LightGreen,
        borderRadius: BorderRadius.circular(12),
      ),
      child: BarChart(
        BarChartData(
          borderData: FlBorderData(
            show: true, // Removes the outer borders of the bar chart
          ),
          maxY: 800, // Sets the maximum range for the y-axis
          barGroups: [
            BarChartGroupData(
              x: 0,
              barRods: [
                BarChartRodData(
                  toY: 600, // Height of the bar on the y-axis
                  width: 10, // width of the bar
                  color: AppColors.BlueButton, // color of the bar
                  borderRadius: BorderRadius.circular(
                    3,
                  ),),
                  BarChartRodData(
                  toY: 150, // Height of the bar on the y-axis
                  width: 10, // width of the bar
                  color: AppColors.MainGreen, // color of the bar
                  borderRadius: BorderRadius.circular(
                    3,
                  ), // makes the bar edges circular
                ),
              ],
            ),
            BarChartGroupData(
              x: 1,
              barRods: [
                BarChartRodData(
                  toY: 400, // Height of the bar on the y-axis
                  width: 10, // width of the bar
                  color: AppColors.BlueButton, // color of the bar
                  borderRadius: BorderRadius.circular(
                    3,
                  ),),
                BarChartRodData(
                  toY: 370,
                  width: 10,
                  color: AppColors.MainGreen,
                  borderRadius: BorderRadius.circular(3),
                ),
              ],
            ),
            BarChartGroupData(
              x: 3,
              barRods: [
                BarChartRodData(
                  toY: 750, // Height of the bar on the y-axis
                  width: 10, // width of the bar
                  color: AppColors.BlueButton, // color of the bar
                  borderRadius: BorderRadius.circular(
                    3,
                  ),),
                BarChartRodData(
                  toY: 432,
                  width: 10,
                  color: AppColors.MainGreen,
                  borderRadius: BorderRadius.circular(3),
                ),
              ],
            ),
            BarChartGroupData(
              x: 4,
              barRods: [
                BarChartRodData(
                  toY: 790, // Height of the bar on the y-axis
                  width: 10, // width of the bar
                  color: AppColors.BlueButton, // color of the bar
                  borderRadius: BorderRadius.circular(
                    3,
                  ),),
                BarChartRodData(
                  toY: 250,
                  width: 10,
                  color: AppColors.MainGreen,
                  borderRadius: BorderRadius.circular(3),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
