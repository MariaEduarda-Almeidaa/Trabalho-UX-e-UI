import 'package:flutter/material.dart';
import '../model/consulta.dart';
import '../utils/cores.dart';
import '../widget/consulta_card.dart';
import '../widget/consulta_form.dart';

class ExamsConsultPage extends StatefulWidget {
  const ExamsConsultPage({super.key});

  @override
  State<ExamsConsultPage> createState() => _ExamsConsultPageState();
}

class _ExamsConsultPageState extends State<ExamsConsultPage> {
  final List<Consulta> consultas = [
    Consulta(
      nome: 'Consulta com cardiologista',
      profissional: 'Dr. João Silva',
      data: '24/05/2026',
      horario: '10:00',
      local: 'Clínica Cardio',
    ),
    Consulta(
      nome: 'Exame de sangue',
      profissional: 'Laboratório Central',
      data: '24/05/2026',
      horario: '10:00',
      local: 'Clínica Cardio',
    ),
  ];

  void abrirFormulario() {
    showDialog(
      context: context,
      builder: (_) {
        return ConsultaForm(
          onSalvar: (consulta) {
            setState(() {
              consultas.add(consulta);
            });
          },
        );
      },
    );
  }

  Widget _buildSegmentedControl() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      padding: const EdgeInsets.all(6),
      child: Row(
        children: [
          Expanded(child: _buildSegmentButton('Próximos', true)),
          Expanded(child: _buildSegmentButton('Histórico', false)),
        ],
      ),
    );
  }

  Widget _buildSegmentButton(String label, bool selected) {
    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: selected ? roxo : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        style: TextStyle(
          color: selected ? Colors.white : Colors.black54,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: textoPreto,
        title: const Text('Exames e consultas'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildSegmentedControl(),
            const SizedBox(height: 20),
            ...consultas.map(
              (consulta) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: ConsultaCard(consulta: consulta),
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: roxo,
                minimumSize: const Size.fromHeight(56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: abrirFormulario,
              child: const Text('Agendar novo'),
            ),
          ],
        ),
      ),
    );
  }
}