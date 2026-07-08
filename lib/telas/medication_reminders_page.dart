import 'package:flutter/material.dart';

import '../model/medicamento.dart';
import '../utils/cores.dart';
import '../widget/medicamento_card.dart';
import '../widget/medicamento_form.dart';
class MedicationRemindersPage extends StatefulWidget {
  const MedicationRemindersPage({super.key});

  @override
  State<MedicationRemindersPage> createState() =>
      _MedicationRemindersPageState();
}

class _MedicationRemindersPageState extends State<MedicationRemindersPage> {
  final List<Medicamento> medicamentos = [
    Medicamento(
      titulo: 'Remédio da manhã',
      horario: '08:00',
      quantidade: '1 comprimido',
      nome: 'Ibuprofeno 50mg',
      tomado: true,
    ),
    Medicamento(
      titulo: 'Remédio da tarde',
      horario: '14:00',
      quantidade: '1 comprimido',
      nome: 'Loratadina 50mg',
    ),
  ];

  void abrirFormulario() {
    showDialog(
      context: context,
      builder: (_) {
        return MedicamentoForm(
          onSalvar: (medicamento) {
            setState(() {
              medicamentos.add(medicamento);
            });
          },
        );
      },
    );
  }

  void marcarComoTomado(int index) {
    setState(() {
      medicamentos[index].tomado = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: textoPreto,
        title: const Text('Lembretes de medicação'),
        actions: [
          IconButton(
            onPressed: abrirFormulario,
            icon: const Icon(Icons.add, color: roxo),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            ...medicamentos.asMap().entries.map((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: MedicamentoCard(
                  medicamento: item.value,
                  onTomado: () => marcarComoTomado(item.key),
                ),
              );
            }),
            _buildTipCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildTipCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: azulClaro,
        borderRadius: BorderRadius.circular(24),
      ),
      child: const Text(
        'Dica: mantenha seus horários em dia para melhores resultados!',
        style: TextStyle(color: Colors.black54),
      ),
    );
  }
}