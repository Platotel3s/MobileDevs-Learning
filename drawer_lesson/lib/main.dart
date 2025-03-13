import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: HalamanDrawer()));
}
//home adalah suatu tampilan aplikasi ketika pertama kali dibuka
//Di sini, home nya saya isi dengan tampilan yang ada di class HalamanDrawer
//Setiap tampilan kelas halaman, harus ada classnya untuk menggambarkan tampilannya

class HalamanDrawer extends StatelessWidget { //Membuat class HalamanDrawer yang inherit dari StatelessWidget, syntax @override digunakan untuk metode ini menggantikan metode dari superclass. 
  @override
  Widget build(BuildContext context) { // Widget adalah semua lemen ui, mulai dari teks tombol, gambar,hingga layouts sepert row dan column. 
  //build() adalah metode wajib di setiap ingin menggunakan widget, untuk mendeskripsikan bagaimana UI harus dirender
  //BuildContext adalah tempat untuk menyimpan informasi mengenai posisi widget dalam tanda kurung kurawal
  //context adalah informasi tentang lokasi widget di dalam kurung kurawal. 
    return Scaffold( //Scaffold adalah struktur dasar untuk halaman di flutter membantu menyediakan AppBar,Drawer,FloatingActionButton,BottomNavigationBar,body,dll. Digunakan untuk membangun tampilan aplikasi yang sesuai dengan Material Design. 

    //Contoh bagian dari Scaffold di bawah ini adalah AppBar & drawer. AppBar adalah bagian atas halaman untuk judul dan navigasi. drawer adalah navigasi samping yang bisa ditarik dari kiri maupun kanan.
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

      drawer: //drawer syntax untuk membuat pop bar
          Container(
        //Container disini untuk mengatur lebar pop menu list ketika di klik
        width: 150.0,
        child: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              ListTile(
                leading: Icon(Icons.home),
                title: Text("Home / Beranda", style: TextStyle(fontSize: 12.0)),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.settings),
                title: Text("Pengaturan", style: TextStyle(fontSize: 12.0)),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.logout, color: Colors.red),
                title: Text(
                  "Keluar",
                  style: TextStyle(fontSize: 12.0, color: Colors.red),
                ),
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
