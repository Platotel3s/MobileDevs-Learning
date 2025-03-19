import 'dart:io';

import 'package:flutter/material.dart';
import 'package:muhammadiyah/AboutApp.dart';
import 'package:muhammadiyah/AboutDev.dart';
import 'package:muhammadiyah/MuseumMuhammdiyah.dart';

void main() {
  runApp(MaterialApp(home: MainHome(), title: "Main Home"));
}

class MainHome extends StatelessWidget {
  const MainHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF5DE0E6), Color(0xFF004AAD)], // Warna lebih jelas
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
        child: Stack(
          children: [
            Center(
              child: Opacity(
                opacity: 0.4,
                child: Image.asset("img/md2.png", fit: BoxFit.contain),
              ),
            ),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 90.0,
                    backgroundImage: AssetImage("img/md1.jpg"),
                  ),
                  const SizedBox(height: 20), // Jarak antara gambar dan teks
                  Text(
                    "Muhammadiyah Apps",
                    style: TextStyle(
                      fontSize: 24.0,
                      fontWeight: FontWeight.bold,
                      decorationStyle: TextDecorationStyle.solid,
                    ),
                  ),
                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => MuseumMuhammadiyah()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 19, 92, 22),
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      textStyle: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          10,
                        ), // Membuat sudut tombol lebih halus
                        side: BorderSide(
                          color: Colors.white,
                          width: 2,
                        ), // Memberikan border putih
                      ),
                    ),
                    child: Text("Muhammadiyah Museum"),
                  ),

                  const SizedBox(height: 20,),

                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => AboutDev()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 19, 92, 22),
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      textStyle: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          10,
                        ), // Membuat sudut tombol lebih halus
                        side: BorderSide(
                          color: Colors.white,
                          width: 2,
                        ), // Memberikan border putih
                      ),
                    ),
                    child: Text("About Programmer"),
                  ),

                  const SizedBox(height: 20),
                  // Jarak antara teks dan tombol
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Aboutapp()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 19, 92, 22),
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      textStyle: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          10,
                        ), // Membuat sudut tombol lebih halus
                        side: BorderSide(
                          color: Colors.white,
                          width: 2,
                        ), // Memberikan border putih
                      ),
                    ),
                    child: Text("About App"),
                  ),
                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: () {
                      exit(0);
                    },
                    style:ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 231, 17, 2),
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(horizontal: 20,vertical: 12),
                      textStyle: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: BorderSide(color: Colors.white,width: 2)
                      )
                    ),

                    child:Text("Exit") ,
                  ), // Jarak antara tombol pertama dan kedua
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
