import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: HalamanSatu(),
      title: "Belajar tentang routing untuk API dan pindah halaman",
      routes: <String, WidgetBuilder>{
        '/Halsatu': (BuildContext context) => HalamanSatu(),
        '/Haldua': (BuildContext context) => HalamanDua(),
        '/Haltiga':(BuildContext context) => HalamanTiga(),
      },
    ),
  );
}

class HalamanSatu extends StatelessWidget {
  const HalamanSatu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.red, title: Text("Musik dan Halaman pertama")),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
          onPressed: () {
            Navigator.pushNamed(context, '/Haldua');
          },
          icon: Icon(Icons.headphones, size: 70.0),
        ),
        IconButton(
          onPressed: () {
            Navigator.pushNamed(context, '/Haltiga');
          },
          icon: Icon(Icons.book, size: 70.0),
        ),
          ],
        )
      ),
    );
  }
}

class HalamanDua extends StatelessWidget {
  const HalamanDua({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.red, title: Text("Speaker dan Halaman kedua")),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
          onPressed: () {
            Navigator.pushNamed(context, '/Halsatu');
          },
          icon: Icon(Icons.speaker, size: 70.0),
        ),
        IconButton(
          onPressed: () {
            Navigator.pushNamed(context, '/Haltiga');
          },
          icon: Icon(Icons.book, size: 70.0),
        ),
          ],
        )
      ),
    );
  }
}

class HalamanTiga extends StatelessWidget{
  const HalamanTiga({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.amber[600],title: Text("Buku dan Halaman ketiga"),),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
          onPressed: () {
            Navigator.pushNamed(context, '/Haldua');
          },
          icon: Icon(Icons.headphones, size: 70.0),
        ),
        IconButton(
          onPressed: () {
            Navigator.pushNamed(context, '/Halsatu');
          },
          icon: Icon(Icons.speaker, size: 70.0),
        ),
          ],
        )

      ),
    );
  }
}
