import 'package:cora_projeto/pages/MyWater.dart';
import 'package:cora_projeto/pages/meuspassos.dart';
import 'package:cora_projeto/pages/mybeat.dart';
import 'package:cora_projeto/pages/mydream.dart';
import 'package:flutter/material.dart';

class MyBottomBar extends StatefulWidget {
  const MyBottomBar({super.key});

  @override
  State<MyBottomBar> createState() => _MyBottomBarState();
}

class _MyBottomBarState extends State<MyBottomBar> {
  
    
  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      height: 60,
      color:  Color.fromARGB(255, 59, 59, 59),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 0.1 ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: Icon(Icons.monitor_heart, size: 30),
              color: Colors.white,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (c) => MyBeat()),
                );
              },
            ),

            IconButton(
              icon: Icon(Icons.local_drink_rounded, size: 30),
              color: Colors.white,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (c) => MyWater()),
                );
              },
            ),

            IconButton(
              icon: Icon(Icons.assist_walker, size: 30),
              color: Colors.white,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (c) => MyQuedas()),
                );
              },
            ),

            IconButton(
              icon: Icon(Icons.airline_seat_individual_suite, size: 30),
              color: Colors.white,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (c) => MyDream()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
  }


/*
items: <BottomNavigationBarItem>[
        BottomNavigationBarItem(
            icon: Icon(Icons.monitor_heart), label: "coração"),
        BottomNavigationBarItem(
            icon: Icon(Icons.local_drink_rounded), label: "água"),
        BottomNavigationBarItem(
            icon: Icon(Icons.directions_run_outlined), label: "passos"),
        BottomNavigationBarItem(
            icon: Icon(Icons.airline_seat_individual_suite), label: "sono"),
      ],
*/