import 'package:flutter/material.dart';

class Adart extends StatelessWidget {
  const Adart({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Padding(padding: EdgeInsets.all(10.0)),
          CircleAvatar(radius: 50, backgroundImage: AssetImage("img/md1.jpg")),
          SizedBox(height: 20),
          Text("AD / ART Muhammadiyah"),
        ],
      ),
    );
  }
}
