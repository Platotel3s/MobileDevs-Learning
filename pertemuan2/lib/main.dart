//MEmbuat style, text dan icon

import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: HalamanSatu()));
}

// Jika sudah membuat void, selanjutnya kita buat class'HalamanSatu()' agar void main() bisa berjalan
// Karena pada di baris ke-5 kita menggunakan sintaks runApp() yang akan mengeksekusi nama class yang ada di dalamnya
class HalamanSatu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: 
         Container(//untuk membuat kotak
          color: const Color.fromARGB(255, 5, 37, 63),
          width: 500.0,
          height: 200.0,
          child: Center(//Untuk menengahkan kotak biru
            child:Column(//menggunakan column agar bisa menampung lebih dari satu widget
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(//Teks yang ada di dalam kotak biru
                  "Tutorial membuat style seperti css",
                  style: TextStyle(
                  color: Colors.red,
                  fontFamily: "Serif",
                  fontSize: 24.0,
                  ),
                ),
                Icon(
                  Icons.android,
                  color: Colors.cyanAccent,
                  size: 80.0,
                  ),
              ],
            ),
        ),
      ),
    );
  }
}

//kalau kita mau membuat kotak birunya di tengah, maka kita buat property center di baris 15 sebelum syntax 'Container()'