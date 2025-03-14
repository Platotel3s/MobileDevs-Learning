import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: HalamanSatu(),
      title: "Belajar tentang routing untuk API dan pindah halaman",
      routes: <String, WidgetBuilder>{
        '/Halsatu': (BuildContext context) => HalamanSatu(),
        '/Haldua': (BuildContext context) => HalamanDua(),
      },
    ),
  );
}

class HalamanSatu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.red, title: Text("Musik")),
      body: Center(
        child: IconButton(
          onPressed: () {
            Navigator.pushNamed(context, '/Haldua');
          },
          icon: Icon(Icons.headphones, size: 70.0),
        ),
      ),
    );
  }
}

class HalamanDua extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.red, title: Text("Speaker")),
      body: Center(
        child: IconButton(
          onPressed: () {
            Navigator.pushNamed(context, '/Halsatu');
          },
          icon: Icon(Icons.speaker, size: 70.0),
        ),
      ),
    );
  }
}
