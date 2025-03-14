import 'package:flutter/material.dart';
import './hal_komputer.dart' as komputer;
import './hal_radio.dart' as radio;
import './hal_tws.dart' as tws;
import './hal_smartphone.dart' as hp;

void main() {
  runApp(MaterialApp(home: Home(), title: "Aplikasi ini-itu"));
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> with SingleTickerProviderStateMixin {
  late TabController controller;

@override
  void initState() {
    controller = TabController(length: 4, vsync: this);
    super.initState();
  }

@override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

@override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Daftar Elektronik",style: TextStyle(color: Colors.white),),
        backgroundColor: const Color.fromARGB(255, 13, 102, 16),
        bottom: TabBar(
          tabs: 
          <Widget>[
            Tab(icon: Icon(Icons.computer,color: Colors.white),),
            Tab(icon: Icon(Icons.smartphone,color: Colors.white),),
            Tab(icon: Icon(Icons.radio,color: Colors.white),),
            Tab(icon: Icon(Icons.headphones,color: Colors.white),),
          ],
          controller: controller,
        ),
      ),
      body: 
        TabBarView(
          controller: controller,
          children: <Widget>[
            komputer.HalKomputer(),
            hp.HalSmartphone(),
            radio.HalRadio(),
            tws.HalTws(),
          ]
        ),

        // bottomNavigationBar: 
        // Material(
        //   color: Colors.green,
        //   child: TabBar(
        //   tabs: 
        //   <Widget>[
        //     Tab(icon: Icon(Icons.computer,color: Colors.white),),
        //     Tab(icon: Icon(Icons.smartphone,color: Colors.white),),
        //     Tab(icon: Icon(Icons.radio,color: Colors.white),),
        //     Tab(icon: Icon(Icons.headphones,color: Colors.white),),
        //   ],
        //   controller: controller,
        // ),
        // ),
    );
  }
}

//Tab bar adalah salah satu widget flutter yang mengarahkan ke halaman lain tanpa routing
/*
  Langkah-langkah membuat Tab bar : 
    1. Buat void main(). 
    2. Deklarasikan halaman utama. Dalam kode ini halaman utamanya adalah 'Home()' dengan judul aplikasi ini-itu. (Baris 8)
    3. Buatlah kelas Home dengan perluasan / extends StatefulWidget. StatefulWidget adalah widget yang bisa berubah selama aplikasi berjalan (kebalikan StatelessWidget), memiliki state yang bisa diperbarui (misalnya ketika tombol ditekan), StatefulWidget digunakan jika ada widget TextField,CheckBox,CounterApp,dll. Pembuatan class Home() bertujuan membuat halaman utama ketika aplikasi dibuka. 
    4. Kemudian buatlah Tab Bar yang letaknya masih di dalam AppBar
    5. Buatlah TabController. 

*/
