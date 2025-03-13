import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(title: "Card & Parsing", home: HalSatu()));
}

class HalSatu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Belajar Card dan Parsing",
          style: TextStyle(color: Colors.green),
        ),
      ),
      body: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            CardSaya(icon: Icons.home, teks: 'Beranda', warnaIcon: Colors.black,),
            CardSaya(icon: Icons.settings, teks: 'Pengaturan',warnaIcon: Colors.black,),
            CardSaya(icon: Icons.logout,teks: 'Keluar',warnaIcon: Colors.red,),
          ],
        ),
      ),
    );
  }
}

class CardSaya extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15.0),
      child: Card(
              color: const Color.fromARGB(255, 209, 209, 209),
              child: Column(
                children: <Widget>[
                  Icon(
                    icon,
                    size: 50.0,
                    color: warnaIcon,
                  ),
                  Text(
                    teks,
                    style: TextStyle(
                      fontSize: 20.0
                      )
                    ),
                ],
              ),
            ),
    );
  }

  final IconData icon;
  final String teks;
  final Color warnaIcon;

  const CardSaya({super.key, required this.icon,required this.teks,required this.warnaIcon});
}
