//Cara memulai project dan menjadikan objek konten di tengah

import 'package:flutter/material.dart';

void main() {
  runApp(new MaterialApp(home: new HalHalo()));
}

class HalHalo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return new Scaffold(
      body: new Center(
        child: Text("Syaiful Yudha Platoteles"),
      ),
    );
  }
}
