import 'package:flutter/material.dart';
import '../utils/cores.dart';

class ExamsConsultPage extends StatelessWidget {
  const ExamsConsultPage({super.key});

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
            _buildSegmentedControl(context),
            const SizedBox(height: 20),
            _buildAppointmentCard(
              image: Icons.person,
              name: 'Consulta com cardiologista',
              professional: 'Dr. João Silva',
              date: '24/05/2026 às 10:00',
              place: 'Clínica Cardio',
            ),
            const SizedBox(height: 16),
            _buildAppointmentCard(
              image: Icons.bloodtype,
              name: 'Exame de sangue',
              professional: 'Laboratório Central',
              date: '24/05/2026 às 10:00',
              place: 'Clínica Cardio',
            ),
            const SizedBox(height: 16),
            _buildAppointmentCard(
              image: Icons.person_outline,
              name: 'Retorno com endocrinologista',
              professional: 'Dra. Ana Costa',
              date: '14/05/2026 às 10:00',
              place: 'Clínica Bem Estar',
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: roxo,
                minimumSize: const Size.fromHeight(56),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              onPressed: () {},
              child: const Text('Agendar novo'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSegmentedControl(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      padding: const EdgeInsets.all(6),
      child: Row(
        children: [
          Expanded(child: _buildSegmentButton(context, 'Próximos', true)),
          Expanded(child: _buildSegmentButton(context, 'Histórico', false)),
        ],
      ),
    );
  }

  Widget _buildSegmentButton(BuildContext context, String label, bool selected) {
    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: selected ? roxo : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
      ),
      alignment: Alignment.center,
      child: Text(label, style: TextStyle(color: selected ? Colors.white : Colors.black54, fontWeight: FontWeight.w600)),
    );
  }

  Widget _buildAppointmentCard({
    required IconData image,
    required String name,
    required String professional,
    required String date,
    required String place,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          const BoxShadow(color: Color.fromRGBO(0, 0, 0, 0.04), blurRadius: 16, offset: Offset(0, 8)),
        ],
      ),
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          CircleAvatar(radius: 28, backgroundColor: azulClaro, child: Icon(image, color: roxo, size: 28)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 6),
                Text(professional, style: const TextStyle(color: Colors.black54, fontSize: 13)),
                const SizedBox(height: 6),
                Text(date, style: const TextStyle(color: Colors.black54, fontSize: 12)),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios, size: 18, color: Colors.black26),
        ],
      ),
    );
  }
}
