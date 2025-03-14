import 'package:flutter/material.dart';

class HalSmartphone extends StatelessWidget {
  const HalSmartphone({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: Column(
          children: [
            Padding(padding: EdgeInsets.all(20)),
            Text("SMARTPHONE",style: TextStyle(fontSize: 40.0),),
            Padding(padding: EdgeInsets.all(10)),
            Icon(Icons.smartphone,size: 80.0,),
          ],
        ),
      ),
    );
  }
}