import 'package:cora_projeto/pages/myhomepage.dart';
import 'package:cora_projeto/widget/mybottombar.dart';
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: MyQuedas(), debugShowCheckedModeBanner: false));

class MyQuedas extends StatefulWidget {
  const MyQuedas({super.key});
  @override
  State<MyQuedas> createState() => _MyQuedasState();
}

class _MyQuedasState extends State<MyQuedas> {
  bool _isMonitoring = true;

  void _simulateFall() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.warning, color: Colors.red, size: 50),
        title: const Text('Queda Detectada!', style: TextStyle(fontWeight: FontWeight.bold)),
        content: const Text('Você está bem? Se não responder, o socorro será chamado em 2 minutos.'),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            child: const Text('Estou Bem', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        title: const Text('Monitor de Quedas'),
        backgroundColor: const Color.fromARGB(255, 59, 59, 59),
        foregroundColor: Colors.white,
          leading: IconButton(
          color: Colors.white,
          icon: Icon(Icons.arrow_back),
          onPressed: () {
                    Navigator.push(
                  context, MaterialPageRoute(builder: (c) => MyHomePage()
                  )
                );
          },
        )
      ),

      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _isMonitoring ? Icons.gpp_good : Icons.gpp_bad,
              size: 100,
              color: _isMonitoring ? Colors.green : Colors.grey,
            ),
            const SizedBox(height: 10),
            Text(
              _isMonitoring ? 'Monitoramento Ativo' : 'Sensor Desativado',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: () => setState(() => _isMonitoring = !_isMonitoring),
              icon: Icon(_isMonitoring ? Icons.pause : Icons.play_arrow),
              label: Text(_isMonitoring ? 'Pausar Sensor' : 'Ativar Sensor'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: _isMonitoring ?const Color.fromARGB(255, 59, 59, 59) : Color.fromARGB(255, 196, 196, 196),
                foregroundColor: Colors.white,
              ),
            ),
            const SizedBox(height: 15),
            TextButton(
              onPressed: _simulateFall,
              child: const Text('Simular Queda (Teste)', style: TextStyle(color: Color.fromARGB(255, 133, 133, 133), fontSize: 16)),
            ),
          ],
        ),
      ),
      bottomNavigationBar: MyBottomBar(),
    );
  }
}
