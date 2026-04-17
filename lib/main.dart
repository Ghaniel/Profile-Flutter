import 'package:flutter/material.dart';
import 'package:profil_diri/page2.dart';

void main() => runApp(MaterialApp(  
  debugShowCheckedModeBanner: false,
  home: home(),
));

class home extends StatelessWidget {
  const home({ Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width, //lebar diatur sesuai dengan lbar layar
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("images/background.jpg"),
            fit: BoxFit.cover,
            )
        ),


        child: Stack(
          alignment: Alignment.center ,
          children: <Widget>[
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.shortestSide, //tinggi menyesuaikan isi konten didalam container
              padding: EdgeInsets.all(20.0),
              alignment: Alignment.center,
              child: Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0),),
                color: Color.fromRGBO(255, 209, 209, 217),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[

                        CircleAvatar(
                          radius: 100.0,
                          backgroundImage: AssetImage("images/profilewk2.png"),
                        ),
                        SizedBox(height: 10),
                        Text("Ghaniel Ni'Hat Faturahman",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 18, color: Color.fromARGB(255, 255, 255, 255))
                        ),
                        SizedBox(height: 10),
                        Text("Saya adalah siswa SMK Wikrama Bogor jurusan PPLG .",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16, color: Color.fromARGB(255, 255, 255, 255))
                        ),
                        SizedBox(height: 30),
                        ElevatedButton(onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => Page2()));
                        }, child: Text("See More!", style: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),)
                        )
                      ],
                    ),
                  ),
              ),
            )
          ],
        ),
      ),
    );
  }
}