import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: HalamanDrawer()));
}

class HalamanDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber,
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        leading: Builder(
          builder:
              (context) => IconButton(
                icon: Icon(Icons.list),
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
              ),
        ),
        title: Center(child: Text("E-Raport Daaruttaqwa")),
        actions: [Icon(Icons.book)],
      ),
      
      drawer: 
      Container( //Container disini untuk mengatur lebar pop menu list ketika di klik
        width: 150.0,
        child: 
        Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            ListTile(
              leading: Icon(Icons.home),
              title: Text("Home / Beranda",style: TextStyle(fontSize: 12.0),),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text("Pengaturan",style: TextStyle(fontSize: 12.0),),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.logout,color: Colors.red,),
              title: Text("Keluar",style: TextStyle(fontSize: 12.0,color: Colors.red),),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      ),
    );
  }
}
