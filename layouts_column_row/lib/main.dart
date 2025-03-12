import 'package:flutter/material.dart';

void main() {
  runApp(
     MaterialApp(
      title: "Belajar membuat layout (row & column)",
      home: HalamanSatu(),
    ),
  );
}

class HalamanSatu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[200],
      appBar: AppBar(
        backgroundColor: Colors.red,
        leading: Icon(Icons.list),
        title: Center(
          child: Text("E-Raport Daaruttaqwa"),
        ),
        actions: <Widget>[
          Icon(Icons.search),
        ],
      ),
      body: Container(
        color: Colors.white,
        child: Row(
          children: <Widget>[
            Icon(Icons.book,size: 70.0,color: Colors.blue,),
            Icon(Icons.menu,size: 70.0,color: Colors.green,),
            Icon(Icons.settings,size: 70.0,color: Colors.blueGrey,),
          ],
        ),

//Kalau mau Mau berderet ke bawah pakai syntaks column
        // child: Column(
        //   mainAxisAlignment: MainAxisAlignment.start,
        //   children: [
        //     Icon(Icons.book,size: 70.0,color: Colors.blue,),
        //     Icon(Icons.schedule,size: 70.0,color: Colors.blue,),
        //     Icon(Icons.list,size: 70.0,color: Colors.blue,),
        //   ],
        // ),
        
      ),
    );
  }
}
