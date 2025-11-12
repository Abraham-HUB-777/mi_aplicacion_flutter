import 'package:flutter/material.dart';

void main(){
  runApp(MiAplicacion());
}

class MiAplicacion extends StatelessWidget {
  const MiAplicacion({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "MIÑA APLICACION",
      home: PantallaPrincipal(),
    );
  }
}

class PantallaPrincipal extends StatelessWidget {
  const PantallaPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent[200],
        centerTitle: true,
        title: Text(
        "MI APP",
        style: TextStyle(
          color: Colors.brown[600]),),
      ),
      body: Center(
        child: Container(
          child: ElevatedButton(onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => PantallaSecundaria(),));
          }, child: Icon(Icons.account_balance_sharp,color: Colors.brown[600],)),
        ),
      ),
      backgroundColor: Colors.deepOrange[100]
    );
  }
}

class PantallaSecundaria extends StatelessWidget {
  const PantallaSecundaria({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent[200],
        centerTitle: true,
        title: Text(
        "Pantalla Secundaria",
        style: TextStyle(
          color: Colors.brown[600]),),
      ),
      body: Center(
        child: Container(
          child: ElevatedButton(onPressed: () {
            Navigator.pop(context);
          }, 
          child: Icon(
            Icons.account_balance_sharp,color:
             Colors.brown[600],)),
        ),
      ),
      backgroundColor: Colors.deepOrange[100],
    );
  }
}