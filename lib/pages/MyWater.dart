import 'package:cora_projeto/pages/myhomepage.dart';
import 'package:cora_projeto/widget/mybottombar.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: MyWater(),
    debugShowCheckedModeBanner: false,
  ));
}

class MyWater extends StatefulWidget {
  const MyWater({super.key});

  @override
  State<MyWater> createState() => _MyWaterState();
}

class _MyWaterState extends State<MyWater> {
  final TextEditingController _waterController = TextEditingController();
  final List<Map<String, String>> _records = [];
  int _totalAmount = 0;

  void _addWaterRecord() {
    final String amountText = _waterController.text;
    if (amountText.isEmpty) return;

    final int? amount = int.tryParse(amountText);
    if (amount == null || amount <= 0) return;

    final String currentTime = "${DateTime.now().hour.toString().padLeft(2, '0')}:${DateTime.now().minute.toString().padLeft(2, '0')}";

    setState(() {
      _records.insert(0, {
        'amount': '$amount ml',
        'time': currentTime,
      });
      _totalAmount += amount;
    });

    _waterController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro de Água'),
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
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Painel de Total Consumido
            Card(
              color:  Color.fromARGB(255, 202, 202, 202),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.water_drop, color: Color.fromARGB(255, 0, 0, 0), size: 40),
                    const SizedBox(width: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Total de Hoje', style: TextStyle(fontSize: 16)),
                        Text(
                          '$_totalAmount ml',
                          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color.fromARGB(255, 12, 12, 12)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Campo de Entrada de Dados
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _waterController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Quantidade (ml)',
                      hintText: 'Ex: 300',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.local_drink),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _addWaterRecord,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 59, 59, 59),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(16),
                  ),
                  child: const Text('Adicionar'),
                ),
              ],
            ),
            const SizedBox(height: 25),

            // Histórico de Registros
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Histórico de Hoje',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: _records.isEmpty
                  ? const Center(child: Text('Nenhum registro ainda.'))
                  : ListView.builder(
                      itemCount: _records.length,
                      itemBuilder: (context, index) {
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          child: ListTile(
                            leading: const Icon(Icons.check_circle, color: Colors.green),
                            title: Text(_records[index]['amount']!),
                            subtitle: Text('Registrado às ${_records[index]['time']}'),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: MyBottomBar(),
    );
  }
}
