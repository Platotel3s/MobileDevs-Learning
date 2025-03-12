import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: HalamanSatu(),
    title: "Eraport Daruttaqwa",
  ));
}

class HalamanSatu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[200],
      appBar: AppBar(
        backgroundColor: Colors.red,
        leading: Icon(Icons.home),
        title: Center(
          child: Text("E-Raport Daaruttaqwa"),
        ),
        actions: <Widget>[
          Icon(Icons.search),
        ],
      ),
    );
  }
}
