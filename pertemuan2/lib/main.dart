//MEmbuat style, text dan icon

import 'package:flutter/material.dart';

void main() {
  runApp(new MaterialApp(
    home: new HalamanSatu(),
  ));
}
// Jika sudah membuat void, selanjutnya kita buat class'HalamanSatu()' agar void main() bisa berjalan
// Karena pada di baris ke-5 kita menggunakan sintaks runApp() yang akan mengeksekusi nama class yang ada di dalamnya
class HalamanSatu extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return new Scaffold(
      body: new Container( //untuk membuat kotak 
        child: new Center( //Untuk menengahkan kotak
          child: new Text("Tutorial membuat style seperti css"),
        ),
      ),
    );
  }
}
