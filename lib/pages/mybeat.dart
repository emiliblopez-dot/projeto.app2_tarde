import 'package:cora_projeto/pages/myhomepage.dart';
import 'package:cora_projeto/widget/mybottombar.dart';
import 'package:flutter/material.dart';

class MyBeat extends StatefulWidget {
  const MyBeat({super.key});

@override
  State<MyBeat> createState() => _HeartBeatPageState();
}

class _HeartBeatPageState extends State<MyBeat>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _pulseAnimation;
  final int _bpm = 72; 

  @override
  void initState() {
    super.initState();

    final durationInMs = (60000 / _bpm).round();

    _controller = AnimationController(
      duration: Duration(milliseconds: durationInMs),
      vsync: this,
    )..repeat(reverse: true); 

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.25).animate(
      CurvedAnimation(parent: _controller, curve: Curves.bounceOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 59, 59, 59),
      appBar: AppBar(
        title: const Text('Monitor Cardíaco', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          color: Colors.white,
          icon: Icon(Icons.arrow_back),
          onPressed: () {
                  Navigator.push(
                  context, MaterialPageRoute(builder: (c) => MyHomePage()
                  )
                );
          },
          // O botão de voltar aparece automaticamente se houver uma página anterior
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ScaleTransition(
              scale: _pulseAnimation,
              child: const Icon(
                Icons.favorite,
                color: Colors.redAccent,
                size: 140,
              ),
            ),
            const SizedBox(height: 40),
            Text(
              '$_bpm',
              style: const TextStyle(
                fontSize: 64,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const Text(
              'BPM',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
                letterSpacing: 2,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: MyBottomBar(),
    );
  }
}
