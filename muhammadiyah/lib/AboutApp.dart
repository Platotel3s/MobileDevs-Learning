import 'package:flutter/material.dart';
import 'package:muhammadiyah/main.dart';

class Aboutapp extends StatelessWidget {
  const Aboutapp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF5DE0E6), Color(0xFF004AAD)],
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
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Tentang Aplikasi",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 30.0),
                    Text(
                      "Muhammadiyah App adalah aplikasi informasi seputar keorganisasian Muhammadiyah. Mencakup AD/ART Muhammadiyah siapa pendiri Muhammadiyah, sejarah beridirinya Muhammadiyah, kader-kader Muhammadiyah, pimpinan Muhammdiyah dari awal - sekarang, organisasi otonom Muhammadiyah, Cabang istimewa Muhammadiyah, Aset yang dimiliki Muhammadiyah, struktur organisasi Muhammadiyah dan pembagian wilayahnya, dan lain-lain",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18.0,
                        color: Colors.black,
                      ),
                    ),
                    ElevatedButton(onPressed: ()=>{
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>MainHome()))
                    },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 19, 92, 22),
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      textStyle: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10), // Membuat sudut tombol lebih halus
                        side: BorderSide(color: Colors.white, width: 2), // Memberikan border putih
                      ),
                      ), 
                    child: Icon(Icons.home,color: Colors.white,),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
