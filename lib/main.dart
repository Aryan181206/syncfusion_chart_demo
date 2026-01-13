import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_chart_demo/chart_demo/CartesianChart.dart';
import 'package:syncfusion_chart_demo/chart_demo/PyramidChart.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import 'chart_demo/CircularChart.dart';
import 'chart_demo/FunnelChart.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      home: MyHomePage(),

    );
  }
}




class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 0;
  static const List<Widget> _screens = <Widget>[Cartesianchart() , Circularchart() , Pyramidchart() , Funnelchart()];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Charts" , style: TextStyle(fontWeight: FontWeight.bold , color: Colors.black , fontSize: 28),),
        centerTitle: true,
        backgroundColor: Colors.white12,
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white12,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.line_axis_outlined) , label: "Cartesian"),
          BottomNavigationBarItem(icon: Icon(Icons.circle_outlined) , label: "Circular"),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.triangle ), label: "Pyramid"),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.speaker) , label: "Funnel"),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
      ),
    );
  }
}

