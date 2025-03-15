import 'package:flutter/material.dart';

class Radio extends StatelessWidget {
  const Radio ({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Padding(padding: EdgeInsets.all(10.0)),
          Text("RADIO",style: TextStyle(fontSize: 30.0),),
          Padding(padding: EdgeInsets.all(10.0)),
          Image(image: NetworkImage("https://i.pinimg.com/736x/43/11/77/43117731a4ea5663142e709762f053f1.jpg"),width: 150.0,),
        ],
      ),
    );
  }
}
