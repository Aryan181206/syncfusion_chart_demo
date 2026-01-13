import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';


class Circularchart extends StatefulWidget {
  const Circularchart({super.key});

  @override
  State<Circularchart> createState() => _CircularchartState();
}

class _CircularchartState extends State<Circularchart> {

  late TooltipBehavior _tooltipBehavior;


  @override
  void initState(){
    _tooltipBehavior =  TooltipBehavior(
      enable: true,
     );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // pie chart
              Padding(
                padding: const EdgeInsets.only(top: 18.0),
                child: SfCircularChart(
                  tooltipBehavior: _tooltipBehavior,
                  title: ChartTitle(text: "Pie Chart" , textStyle: TextStyle(color: Colors.black , fontSize: 18 , fontWeight: FontWeight.bold)),
                  legend: Legend(isVisible: true),
                  series: <CircularSeries>[
                    PieSeries<ChartData ,String>(
                      dataSource: [
                        ChartData('John', 35.8),
                        ChartData('Aryan', 21.5),
                        ChartData('Siya', 17.4),
                        ChartData('Herry', 12.3),
                      ],
                        xValueMapper: (ChartData data, _) => data.x,
                        yValueMapper: (ChartData data, _) => data.y,
                        dataLabelSettings:DataLabelSettings(isVisible : true),
                        explode: true,
                        explodeIndex: 1,
                        radius: '100%'
                    )
                  ],
                ),
              ),

              SizedBox(height: 20,),
              // Doughnut Chart
              SfCircularChart(
                tooltipBehavior: _tooltipBehavior,
                legend: Legend(isVisible: true),
                title: ChartTitle(text : "Doughnut Chart" , textStyle: TextStyle(color: Colors.black , fontSize: 18 , fontWeight: FontWeight.bold)),
                series: <CircularSeries>[
                  DoughnutSeries<ChartData , String>(
                    dataSource: [
                      ChartData('John', 31.8),
                      ChartData('Aryan', 8.5),
                      ChartData('Siya', 17.4),
                      ChartData('Herry', 40.3),
                    ],
                      xValueMapper: (ChartData data, _) => data.x,
                      yValueMapper: (ChartData data, _) => data.y,
                    radius: '100%',
                    innerRadius: '60%',
                    dataLabelSettings: DataLabelSettings(isVisible: true ),
                  )
                ],
              ),

              SizedBox(height: 20,),
              // 3rd Radial bar
              SfCircularChart(
                tooltipBehavior: _tooltipBehavior,
                legend: Legend(isVisible: true),
                title: ChartTitle(text: "Radial Bar" , textStyle: TextStyle(color: Colors.black , fontSize: 18 , fontWeight: FontWeight.bold)),
                series: <CircularSeries>[
                  RadialBarSeries<ChartData , String>(
                      useSeriesColor: true,
                      maximumValue: 60,
                      trackOpacity: 0.3,
                    dataSource: [
                      ChartData('David', 25),
                      ChartData('Steve', 48),
                      ChartData('Jack', 34),
                      ChartData('Others', 52)
                    ],
                      xValueMapper: (ChartData data, _) => data.x,
                      yValueMapper: (ChartData data, _) => data.y,
                      cornerStyle: CornerStyle.bothCurve,
                    dataLabelSettings: DataLabelSettings(isVisible: true),
                    radius: '100%',
                  )
                ],
              ),
              SizedBox(height: 20,)
            ],
          ),
        ),
      ),
    );
  }
}


class ChartData {
  ChartData(this.x, this.y);
  final String x;
  final double y;
}
