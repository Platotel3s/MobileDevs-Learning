import 'package:flutter/material.dart';

class HalKomputer extends StatelessWidget {
  const HalKomputer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: Column(
          children: [
            Padding(padding: EdgeInsets.all(20)),
            Text("Komputer",style: TextStyle(fontSize: 40.0),),
            Padding(padding: EdgeInsets.all(10)),
            Icon(Icons.computer,size: 80.0,),
          ],
        ),
      ),
    );
  }
}