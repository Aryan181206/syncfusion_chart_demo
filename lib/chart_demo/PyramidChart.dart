import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class Pyramidchart extends StatefulWidget {
  const Pyramidchart({super.key});

  @override
  State<Pyramidchart> createState() => _PyramidchartState();
}

class _PyramidchartState extends State<Pyramidchart> {

  late TooltipBehavior _tooltipBehavior;

  @override
  void initState(){
    _tooltipBehavior = TooltipBehavior(enable: true );
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: SfPyramidChart(

            tooltipBehavior: _tooltipBehavior,
            legend: Legend(
                isVisible: true ,
                position: LegendPosition.bottom,
            ),
            title: ChartTitle(text: "Pyramid Chart" , textStyle: TextStyle(color: Colors.black , fontSize: 22 , fontWeight: FontWeight.bold)),
              series:PyramidSeries<ChartData, String>(
                  //gapRatio: 0.1,
                  // explode: true,
                  // explodeOffset: '5%',
                  // explodeIndex: 2,
                  height: '100%',
                  width: '60%',
                  dataSource:[
                    ChartData('David', 25),
                    ChartData('Steve', 38),
                    ChartData('Jack', 34),
                    ChartData('Others', 52)
                  ],
                  dataLabelSettings: DataLabelSettings(
                      isVisible: true ,
                      labelPosition: ChartDataLabelPosition.outside,
                      useSeriesColor: true,
                      overflowMode: OverflowMode.trim,
                      textStyle: TextStyle( fontSize: 18 , fontWeight: FontWeight.bold)),

                  xValueMapper: (ChartData data, _) => data.x,
                  yValueMapper: (ChartData data, _) => data.y
              )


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

