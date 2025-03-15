import 'package:flutter/material.dart';

class Komputer extends StatelessWidget {
  const Komputer({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Padding(padding: EdgeInsets.all(10.0)),
          Text("Komputer",style: TextStyle(fontSize: 30.0),),
          Padding(padding: EdgeInsets.all(10.0)),
          Image.asset("img/computer.jpg",width: 150.0,),
        ],
      ),
    );
  }
}
