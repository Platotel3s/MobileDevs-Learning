import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(title: "Belajar Listing", home: Home()));
}

class Home extends StatelessWidget {
  const Home({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text(
          "Developer / Fullstack Distro",
          style: TextStyle(color: Colors.black, fontSize: 20.0),
        ),
      ),
      body: ListView(children: <Widget>[
            ListOs(gambar: "https://i.pinimg.com/736x/40/d2/18/40d218ecdc36fbf058073f7def5e26a0.jpg", teks: "Manjaro linux",desc: "Tutorial instalasi Manjaro",),
            ListOs(gambar: "https://i.pinimg.com/736x/b5/bb/1a/b5bb1a026e4e333e2ff5d850958d4fb6.jpg", teks: "Arch linux",desc: "Tutorial instalasi Arch linux",),
            ListOs(gambar: "https://i.pinimg.com/736x/3c/a5/dc/3ca5dc57b2e49bf8a46bf84d1ba5d5d5.jpg", teks: "Fedora linux",desc: "Tutorial instalasi Fedora",),
            ListOs(gambar: "https://i.pinimg.com/736x/0c/10/ff/0c10ff8191968bc093c5b23525c290d9.jpg", teks: "Redhat linux",desc: "Tutorial instalasi Redhat"),
            ListOs(gambar: "https://i.pinimg.com/736x/5d/dc/2a/5ddc2a3bff5a230e41e048f4f82a29c6.jpg", teks: "Ubuntu OS",desc: "Tutorial instalasi Ubuntu"),
            ListOs(gambar: "https://i.pinimg.com/736x/b1/51/fb/b151fb3773bbca513104c696f261672e.jpg", teks: "Black arch linux",desc: "Tutorial instalasi Black Arch"),
            ListOs(gambar: "https://i.pinimg.com/736x/82/6b/54/826b5474ac2b1d0796926894c2927489.jpg", teks: "Kali linux",desc: "Tutorial instalasi Kali linux"),
            ListOs(gambar: "https://i.pinimg.com/736x/a0/96/32/a096321b17d4df300eab3c6872e74154.jpg", teks: "Parrot OS",desc: "Tutorial instalasi Parrot"),


          ],
        ),
    );
  }
}

class ListOs extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10.0),
      child: Center(
        child: Row(
          children: <Widget>[
            Image(
              image: NetworkImage(
                gambar
              ),
              width: 100.0,
            ),
            Container(
              padding: EdgeInsets.all(10.0),
              child: Center(
                child: Column(
                  children: [
                    Text(
              teks,
              style: TextStyle(color: Colors.black, fontSize: 20.0),
              
            ),
            Text(
              desc,
              style: TextStyle(fontSize: 10.0,color: Colors.blueGrey),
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

  const ListOs({super.key, required this.gambar, required this.teks,required this.desc});
  
  final String gambar;
  final String teks;
  final String desc;
}
