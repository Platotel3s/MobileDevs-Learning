import 'package:flutter/material.dart';

class Dahlan extends StatelessWidget {
  const Dahlan({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Column(
            children: [
                Padding(padding: EdgeInsets.all(10.0)),
                CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage("img/me.jpg"),
                ),
                SizedBox(height: 20,),
                Text(
                    "K.H. Ahmad Dahlan"
                )
            ],
        ),
    );
  }
}