import 'package:flutter/material.dart';

class MyUser extends StatelessWidget {
  const MyUser({super.key});

  @override
  Widget build(BuildContext context) {
       return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        children: <Widget>[
          CircleAvatar(
            radius: 60,
            backgroundImage: NetworkImage("https://i.pinimg.com/originals/06/e1/41/06e141cbac40db1a87ffbbb53753be2a.png"),
          ),
          ListTile(
            title: Text("Emili", style: TextStyle(color: Color.fromARGB(255, 255, 255, 255))),
            subtitle: Text("emiliblopez@gmail.com", style: TextStyle(color: Color.fromARGB(255, 255, 255, 255))),
          ),
          Divider(),
          ListTile(
            title: Text("Tipo sanguíneo: O+", style: TextStyle(color: Color.fromARGB(255, 255, 255, 255))),
          ),
          ListTile(
            title: Text("Data de Nascimento:17/01/2009", style: TextStyle(color: Color.fromARGB(255, 255, 255, 255))),
          ),
          ListTile(
            title: Text("Endereço: Rua exemplo, 123", style: TextStyle(color: Color.fromARGB(255, 255, 255, 255))),
          ),
           ListTile(
            title: Text("Telefone: (11) 99999-9999", style: TextStyle(color: Color.fromARGB(255, 255, 255, 255))),
          )
        ],
      ),
    );
  }
}