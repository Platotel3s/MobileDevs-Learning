import 'package:flutter/material.dart';
import 'komputer.dart' as komputer;
import 'tws.dart' as tws;
import 'radio.dart' as radio;
import 'smartphone.dart' as hp;

void main() {
  runApp(MaterialApp(home: Home(), title: "Aplikasi tutorial gambar"));
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> with SingleTickerProviderStateMixin {
  late TabController controller;

  @override
  void initState() {
    controller = TabController(length: 4, vsync: this);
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
        title: Text("Bismillah",style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.green,
        bottom: TabBar(
            tabs: <Widget>[
              Tab(icon: Icon(Icons.computer,color: Colors.black,),),
              Tab(icon: Icon(Icons.smartphone,color: Colors.black,),),
              Tab(icon: Icon(Icons.radio,color: Colors.black,),),
              Tab(icon: Icon(Icons.headset,color: Colors.black,),)
            ],
            controller: controller,
          ),
      ),
      body: TabBarView(
        controller: controller,
        children: <Widget>[
          komputer.Komputer(),
          hp.Smartphone(),
          radio.Radio(),
          tws.Tws(),
        ],
      ),
    );
  }
}
