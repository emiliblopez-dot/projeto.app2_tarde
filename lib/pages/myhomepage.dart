import 'package:cora_projeto/widget/mybottombar.dart';
import 'package:cora_projeto/widget/myuser.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        drawer: Drawer(
          backgroundColor:const Color.fromARGB(255, 59, 59, 59),
          child: MyUser(),
        ),
        appBar: AppBar(
          title: Text("Cora",
              style: TextStyle(color: Colors.white),
              textAlign: TextAlign.center),
          backgroundColor: const Color.fromARGB(255, 59, 59, 59),
        ),
        body: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            // CONTAINER 1: Sincronização
            Container(
              padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Color.fromARGB(255, 233, 233, 233),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color.fromARGB(255, 59, 59, 59)),
            ),
            child: Row(
              children: [
                const Icon(Icons.sync_problem, color:const Color.fromARGB(255, 59, 59, 59)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Sincronização Desativada',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      Text(
                        'Ative para salvar seus dados na nuvem.',
                        style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(foregroundColor: const Color.fromARGB(255, 59, 59, 59)),
                  child: const Text('ATIVAR', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // CONTAINER 2: Quantidade de Passos
          Container(
            padding: const EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Color.fromARGB(255, 233, 233, 233),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.directions_walk, color: const Color.fromARGB(255, 59, 59, 59), size: 28),
                    ),
                    const SizedBox(width: 15),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Passos de Hoje', style: TextStyle(color: Colors.grey, fontSize: 14)),
                        Text(
                          '4.250',
                          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
                Text(
                  'Meta: 6k',
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 14),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // CONTAINER 3: Números de Celular (Emergência)
          Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.contact_phone, color: Colors.blueGrey, size: 22),
                    SizedBox(width: 8),
                    Text(
                      'Contatos de Emergência',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Divider(height: 1),
                
                // Lista de contatos fixos para acionamento rápido
                _buildContactTile('Mãe', '(11) 99999-1111'),
                _buildContactTile('Policia', '(11) 99999-2222'),
                _buildContactTile('Hospital', '(11) 99999-3333'),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: MyBottomBar()
    );
  }

  // Widget auxiliar para estruturar as linhas de telefone do terceiro container
  Widget _buildContactTile(String name, String phone) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
      subtitle: Text(phone, style: const TextStyle(color: Colors.grey, fontSize: 13)),
      trailing: IconButton(
        icon: const Icon(Icons.phone, color: Colors.green),
        onPressed: () {
          // Ação para ligar
        },
      ),
    );
  }
}
