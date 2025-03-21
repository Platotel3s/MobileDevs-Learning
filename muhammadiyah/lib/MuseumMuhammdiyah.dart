import 'package:flutter/material.dart';
import 'pages/adart.dart' as adart;
import 'pages/Dahlan.dart' as dahlan;
import 'pages/exp.dart' as exp;

class MuseumMuhammadiyah extends StatefulWidget {
  const MuseumMuhammadiyah({super.key});

  @override
  State<MuseumMuhammadiyah> createState() => _MuseumMuhammadiyahState();
}

class _MuseumMuhammadiyahState extends State<MuseumMuhammadiyah>
    with SingleTickerProviderStateMixin {
  late TabController controller;

  @override
  void initState() {
    controller = TabController(length: 3, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Museum Muhammadiyah",
          style: TextStyle(color: Colors.black,fontSize: 24.0),
        ),
        backgroundColor: const Color.fromARGB(255, 22, 97, 24),
        bottom: TabBar(tabs: <Widget>[
          Tab(icon: Icon(Icons.rule,color: Colors.black,size: 20.0,),),
          Tab(icon: Icon(Icons.person,color: Colors.black,size: 20.0,),),
          Tab(icon: Icon(Icons.settings,color: Colors.black,size: 20.0,),),
        ],controller: controller,),
      ),
      body: 
      Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0XFF5DE0E6), Color(0XFF004AAD)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
        child: Stack(
          children: [
            TabBarView(
              controller: controller,
              children: <Widget>[
                adart.Adart(),
                dahlan.Dahlan(),
                exp.Exp(),
              ]
            ),
            Center(
              child: Opacity(
                opacity: 0.4,
                child: Image.asset("img/md2.png", fit: BoxFit.contain),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
