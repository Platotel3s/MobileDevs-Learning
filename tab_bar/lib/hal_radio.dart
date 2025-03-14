import 'package:flutter/material.dart';

class HalRadio extends StatelessWidget {
  const HalRadio({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: Column(
          children: [
            Padding(padding: EdgeInsets.all(20)),
            Text("RADIO",style: TextStyle(fontSize: 40.0),),
            Padding(padding: EdgeInsets.all(10)),
            Icon(Icons.radio,size: 80.0,),
          ],
        ),
      ),
    );
  }
}