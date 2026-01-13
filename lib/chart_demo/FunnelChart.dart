import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
class Funnelchart extends StatefulWidget {
  const Funnelchart({super.key});

  @override
  State<Funnelchart> createState() => _FunnelchartState();
}

class _FunnelchartState extends State<Funnelchart> {
  late TooltipBehavior _tooltipBehavior;

  @override
  void initState(){
    _tooltipBehavior = TooltipBehavior(enable: true);
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(  bottom: 28.0),
          child: Center(
            child: SfFunnelChart(
              //funnel size

              tooltipBehavior: _tooltipBehavior,
              legend: Legend(isVisible: true ,position: LegendPosition.bottom),
              title: ChartTitle(text: "Funnel Chart" , textStyle: TextStyle(color: Colors.black , fontSize: 22 , fontWeight: FontWeight.bold)),
              series: FunnelSeries<ChartData , String>(
                height: '75%',
                width: '85%',
                neckHeight: '30%',
                neckWidth: '20%',
                dataSource: [
                  ChartData('Jan', 35),
                  ChartData('Feb', 28),
                  ChartData('Mar', 34),
                  ChartData('Apr', 32),
                  ChartData('May', 40)
                ],
                xValueMapper: (ChartData data, _) => data.x,
                yValueMapper: (ChartData data, _) => data.y,
                dataLabelSettings: DataLabelSettings(isVisible: true , textStyle: TextStyle( fontSize: 18 , fontWeight: FontWeight.bold)),
                //explode: true,
                // explodeOffset: '5%',
                // explodeIndex: 2,
              ),
            ),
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