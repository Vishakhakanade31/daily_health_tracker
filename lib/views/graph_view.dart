import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fl_chart/fl_chart.dart';
import '../controllers/graph_controller.dart';

class GraphView extends StatelessWidget {
  final GraphController controller = Get.put(GraphController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Weekly Steps")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: BarChart(
          BarChartData(
            barGroups: List.generate(controller.steps.length, (index) {
              return BarChartGroupData(
                x: index,
                barRods: [
                  BarChartRodData(toY: controller.steps[index].toDouble()),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}
