import 'package:flutter/material.dart';

class Tws extends StatelessWidget {
  const Tws({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Padding(padding: EdgeInsets.all(10.0)),
          Text("TWS",style: TextStyle(fontSize: 30.0),),
          Padding(padding: EdgeInsets.all(10.0)),
          Image.asset("img/tws.jpg",width: 150.0,),
        ],
      ),
    );
  }
}
