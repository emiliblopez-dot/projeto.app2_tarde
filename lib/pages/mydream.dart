import 'package:cora_projeto/pages/myhomepage.dart';
import 'package:cora_projeto/widget/mybottombar.dart';
import 'package:flutter/material.dart';

class RegistroSono {
  final TimeOfDay dormir;
  final TimeOfDay acordar;
  final double totalHoras;

  RegistroSono({
    required this.dormir,
    required this.acordar,
    required this.totalHoras,
  });
}

class MyDream extends StatefulWidget {
  @override
  _MyDreamState createState() => _MyDreamState();
}

class _MyDreamState extends State<MyDream> {
  TimeOfDay _horarDormir = TimeOfDay(hour: 22, minute: 0);
  TimeOfDay _horarioAcordar = TimeOfDay(hour: 6, minute: 0);
  List<RegistroSono> _historico = [];

  Future<void> _selecionarHorario(BuildContext context, bool isDormir) async {
    final TimeOfDay? novoHorario = await showTimePicker(
      context: context,
      initialTime: isDormir ? _horarDormir : _horarioAcordar,
    );
    if (novoHorario != null) {
      setState(() {
        if (isDormir) {
          _horarDormir = novoHorario;
        } else {
          _horarioAcordar = novoHorario;
        }
      });
    }
  }

  double _calcularHorasDeSono() {
    int minutosDormir = _horarDormir.hour * 60 + _horarDormir.minute;
    int minutosAcordar = _horarioAcordar.hour * 60 + _horarioAcordar.minute;

    if (minutosAcordar < minutosDormir) {
      minutosAcordar += 24 * 60; 
    }

    int diferencaMinutos = minutosAcordar - minutosDormir;
    return diferencaMinutos / 60;
  }

  void _salvarRegistro() {
    final novoRegistro = RegistroSono(
      dormir: _horarDormir,
      acordar: _horarioAcordar,
      totalHoras: _calcularHorasDeSono(),
    );

    setState(() {
      _historico.insert(0, novoRegistro); 
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Noite de sono registrada com sucesso!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:const Color.fromARGB(255, 59, 59, 59),
      appBar: AppBar(
        title: const Text('Registro de Sono', style: TextStyle(color: Colors.white)),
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
        )
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              color: Color.fromARGB(255, 92, 92, 92),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _construirBotaoHorario('Fui Dormir', _horarDormir, () => _selecionarHorario(context, true)),
                        _construirBotaoHorario('Acordei', _horarioAcordar, () => _selecionarHorario(context, false)),
                      ],
                    ),
                    Divider(color: Colors.white24, height: 32),
                    SizedBox(height: 16),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromARGB(60, 46, 46, 46),
                        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: _salvarRegistro,
                      child: Text('Salvar Registro', style: TextStyle(fontSize: 16, color: Colors.white)),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),
            Text(
              'Histórico',
              style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Expanded(
              child: _historico.isEmpty
                  ? Center(child: Text('Nenhum registro ainda.', style: TextStyle(color: Colors.white38)))
                  : ListView.builder(
                      itemCount: _historico.length,
                      itemBuilder: (context, index) {
                        final item = _historico[index];
                        return Card(
                          color: Color.fromARGB(60, 46, 46, 46),
                          margin: EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            leading: Icon(Icons.nights_stay, color: Colors.indigoAccent),
                            title: Text(
                              '${item.totalHoras.toStringAsFixed(1)} horas de sono',
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(
                              'Dormiu: ${item.dormir.format(context)} | Acordou: ${item.acordar.format(context)}',
                              style: TextStyle(color: Colors.white60),
                            ),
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

  Widget _construirBotaoHorario(String titulo, TimeOfDay horario, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text(titulo, style: TextStyle(color: Colors.white60, fontSize: 14)),
            SizedBox(height: 8),
            Text(
              '${horario.hour.toString().padLeft(2, '0')}:${horario.minute.toString().padLeft(2, '0')}',
              style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
    
  }
}
