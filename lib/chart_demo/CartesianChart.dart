

import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class Cartesianchart extends StatefulWidget {
  const Cartesianchart({super.key});

  @override
  State<Cartesianchart> createState() => _CartesianchartState();
}

class _CartesianchartState extends State<Cartesianchart> {
  late TooltipBehavior _tooltipBehavior;

  @override
  void initState(){
    _tooltipBehavior =  TooltipBehavior(enable: true);
    super.initState();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [

            //line chart
            Padding(
              padding: const EdgeInsets.only(top: 10, left: 10.0 , right: 20.0),
              child: SfCartesianChart(
                tooltipBehavior: _tooltipBehavior,
                primaryXAxis: CategoryAxis(),
                primaryYAxis: NumericAxis(title: AxisTitle(text: "No. of Items" , textStyle: TextStyle(color: Colors.black , fontSize: 18 , fontWeight: FontWeight.bold),),),
                title: ChartTitle(text: "Sales Data" , textStyle: TextStyle(color: Colors.black , fontSize: 18 , fontWeight: FontWeight.bold)),
                //legend: Legend(isVisible: false ) ,
                series: <CartesianSeries>[
                  LineSeries <ChartData, String>(
                    dataSource: [
                      // Bind data source
                      ChartData('Jan', 35, Colors.red),
                      ChartData('Feb', 28, Colors.green),
                      ChartData('Mar', 34, Colors.blue),
                      ChartData('Apr', 32, Colors.pink),
                      ChartData('May', 40, Colors.black)
                    ],
                    //color: Colors.black,
                    width: 4,
                    //dashArray: [5,5],
                    pointColorMapper: (ChartData data, _) => data.color,
                    xValueMapper: (ChartData data, _) => data.x,
                    yValueMapper: (ChartData data, _) => data.y,
                    markerSettings: MarkerSettings(isVisible: true ,color: Colors.black , height: 10 , width: 10 , shape: DataMarkerType.diamond),
                    dataLabelSettings: DataLabelSettings(isVisible: true , textStyle: TextStyle(color: Colors.black , fontSize: 18)),
                  )

                ],
              ),
            ),

            // 2nd Area Chart
            Padding(
              padding: const EdgeInsets.only(top: 10.0 , left: 10.0 , right: 20.0),
              child: SfCartesianChart(
                tooltipBehavior: _tooltipBehavior,
                primaryXAxis: CategoryAxis(),
                primaryYAxis: NumericAxis(title: AxisTitle(text: "No. of Items" , textStyle: TextStyle(color: Colors.black , fontSize: 18 , fontWeight: FontWeight.bold),),),
                title: ChartTitle(text: "Stock Price Variation" , textStyle: TextStyle(color: Colors.black , fontSize: 18 , fontWeight: FontWeight.bold)),
                series: <CartesianSeries>[
                  AreaSeries<ChartDataArea, int>(
                    dataSource: [
                      // Bind data source
                      ChartDataArea(1990, 5),
                      ChartDataArea(1991, 3),
                      ChartDataArea(1992, 2),
                      ChartDataArea(1993, 5),
                      ChartDataArea(1994, 2),
                    ],
                    //color: Colors.black,
                    //dashArray: [5,5],
                    gradient: LinearGradient(colors: [
                      Colors.red,
                      Colors.orange,
                      Colors.yellow
                    ]),
                    xValueMapper: (ChartDataArea data, _) => data.x,
                    yValueMapper: (ChartDataArea data, _) => data.y,
                    borderDrawMode: BorderDrawMode.top,
                    borderColor: Colors.blue,
                    borderWidth: 4,
                    markerSettings: MarkerSettings(isVisible: true ,color: Colors.black , height: 10 , width: 10),
                    dataLabelSettings: DataLabelSettings(isVisible: true , textStyle: TextStyle(color: Colors.black , fontSize: 18)),
                  )
                ],
              ),
            ),

            // 3rd bar chart
            Padding(
              padding: const EdgeInsets.only(top: 10.0 , left: 10.0 , right: 20.0),
              child: SfCartesianChart(
                isTransposed: true,
                tooltipBehavior: _tooltipBehavior,
                title: ChartTitle(text: "Bar Chart" , textStyle: TextStyle(color: Colors.black , fontSize: 18 , fontWeight: FontWeight.bold)),
                primaryYAxis: CategoryAxis(title: AxisTitle(text: "Y axis " , textStyle: TextStyle(color: Colors.black , fontSize: 18 , fontWeight: FontWeight.bold),),),
                primaryXAxis: CategoryAxis(title: AxisTitle(text: "X axis" , textStyle: TextStyle(color: Colors.black , fontSize: 18 , fontWeight: FontWeight.bold),),),
                series: <CartesianSeries>[
                  BarSeries<ChartDataArea , int>(
                    dataSource: [
                      ChartDataArea(1, 15),
                      ChartDataArea(2, 8),
                      ChartDataArea(3, 16),
                      ChartDataArea(4, 2),
                      ChartDataArea(5, 14),
                      ChartDataArea(6, 10),
                      ChartDataArea(7, 12),
                      ChartDataArea(8, 7),
                      ChartDataArea(9, 9),
                      ChartDataArea(10, 4),
                    ],
                    xValueMapper: (ChartDataArea data, _) => data.x,
                    yValueMapper: (ChartDataArea data, _) => data.y,
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  )
                ],
              ),
            ),

            //4th bubble chart
            Padding(
              padding: const EdgeInsets.only(bottom: 50 , right: 20 , left: 10 , top: 20),
              child: SfCartesianChart(
                tooltipBehavior: _tooltipBehavior,
                title: ChartTitle(text: "Bubble Chart" , textStyle: TextStyle(color: Colors.black , fontSize: 18 , fontWeight: FontWeight.bold)),
                primaryXAxis: CategoryAxis(title: AxisTitle(text: "X axis" , textStyle: TextStyle(color: Colors.black , fontSize: 18 , fontWeight: FontWeight.bold),),),
                primaryYAxis: NumericAxis(title: AxisTitle(text: "Y axis" , textStyle: TextStyle(color: Colors.black , fontSize: 18 , fontWeight: FontWeight.bold),),),
                series: <CartesianSeries>[
                  BubbleSeries<ChartDataBubble , int>(
                    dataSource: [
                      ChartDataBubble(2000, 5, 10),
                      ChartDataBubble(2001, 3, 15),
                      ChartDataBubble(2002, 2, 20),
                      ChartDataBubble(2003, 5, 25),
                      ChartDataBubble(2004, 2, 30),
                      ChartDataBubble(2005, 1, 35),
                      ChartDataBubble(2006, 3, 40),
                    ],
                      //color: Colors.red,
                      gradient: LinearGradient(colors:[
                        Colors.red,
                        Colors.orange,
                        Colors.yellow
                      ]),
                      xValueMapper: (ChartDataBubble data, _) => data.x,
                      yValueMapper: (ChartDataBubble data, _) => data.y,
                      sizeValueMapper: (ChartDataBubble data, _) => data.size,)
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class ChartData {
  ChartData(this.x, this.y , this.color);
  final String x;
  final double? y;
  final Color? color;
}

class ChartDataArea{
  ChartDataArea(this.x, this.y );
  final int x;
  final double? y;
}

class ChartDataBubble {
  ChartDataBubble(this.x, this.y, this.size);
  final int x;
  final double y;
  final double size;
}
