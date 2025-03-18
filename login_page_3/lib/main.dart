import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: LoginPage(),
    title: "Login jilid 3",
  ));
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 47, 99, 49),
        title: Text("Login jilid 3",style: TextStyle(fontSize: 24.0,),),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network("https://upload.wikimedia.org/wikipedia/commons/thumb/3/3f/QinShiHuang19century.jpg/220px-QinShiHuang19century.jpg",width: 50.0,),
              TextField(decoration: InputDecoration(hintText: "Isi sayyyy nama asli"),),
              SizedBox(height: 20.0,),
              
              TextField(
                obscureText: true,
                decoration: InputDecoration(hintText: "Passwordnya sayyy"),
              ),
              SizedBox(height: 20.0,),
              
              ElevatedButton(
                onPressed: (){
                  
                }, 
                child: Text("Login")
              ,)
            ],
          ),
        ),
      ),
    );
  }
}
