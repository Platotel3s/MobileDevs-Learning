import 'package:flutter/material.dart';

class Smartphone extends StatelessWidget {
  const Smartphone({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Padding(padding: EdgeInsets.all(10.0)),
          Text("SMARTPHONE",style: TextStyle(fontSize: 30.0),),
          Padding(padding: EdgeInsets.all(10.0)),
          Image(image: NetworkImage("https://i.pinimg.com/736x/0a/b7/fc/0ab7fc9cc83dd52a288e07e60ec04e23.jpg"),width: 150.0,)
        ],
      ),
    );
  }
}
