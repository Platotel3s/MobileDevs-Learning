import 'package:flutter/material.dart';
import 'package:muhammadiyah/main.dart';

class AboutDev extends StatelessWidget {
  const AboutDev({super.key});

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
                    CircleAvatar(
                      radius: 90.0,
                      backgroundImage: AssetImage("img/me.jpg"),
                    ),
                    const SizedBox(height: 20.0),
                    Text(
                      "Nama saya adalah Syaiful Yudha Platoteles.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 10.0),
                    Text(
                      "Saya seorang mahasiswa Universitas Muhammadiyah Prof. Dr. Hamka jurusan Teknik Informatika. Saat ini saya bekerja sebagai fullstack developer di suatu instansi, di samping menjadi seorang marebot di suatu masjid ranting Muhammadiyah. Aplikasi ini saya buat untuk mengasah kemampuan saya dan sebagai panduan bagi yang ingin mengenal Muhammadiyah lebih lanjut.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16.0,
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
