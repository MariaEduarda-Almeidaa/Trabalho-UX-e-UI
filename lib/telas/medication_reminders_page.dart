import 'package:flutter/material.dart';
import '../utils/cores.dart';

class MedicationRemindersPage extends StatelessWidget {
  const MedicationRemindersPage({super.key});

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
          IconButton(onPressed: () {}, icon: const Icon(Icons.add, color: roxo)),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildReminderCard(
              color: verdeClaro,
              icon: Icons.check_circle_outline,
              title: 'Remédio da manhã',
              time: '8:00',
              count: '1 comprimido',
              medicine: 'Ibuprofeno 50mg',
              buttonText: 'Tomado',
              buttonColor: Colors.green,
            ),
            const SizedBox(height: 16),
            _buildReminderCard(
              color: vermelhoClaro,
              icon: Icons.notifications_active,
              title: 'Remédio da tarde',
              time: '14:00',
              count: '1 comprimido',
              medicine: 'Loratadina 50mg',
              buttonText: 'Marcar como tomado',
              buttonColor: roxo,
            ),
            const SizedBox(height: 16),
            _buildReminderCard(
              color: azulClaro,
              icon: Icons.nightlight_round,
              title: 'Remédio da noite',
              time: '20:00',
              count: '1 comprimido',
              medicine: 'Dramin 50mg',
              buttonText: 'Pendente',
              buttonColor: Colors.white,
              textColor: textoPreto,
            ),
            const SizedBox(height: 24),
            _buildTipCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildReminderCard({
    required Color color,
    required IconData icon,
    required String title,
    required String time,
    required String count,
    required String medicine,
    required String buttonText,
    required Color buttonColor,
    Color textColor = Colors.white,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(backgroundColor: Colors.white, child: Icon(icon, color: roxo)),
                  const SizedBox(width: 12),
                  Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: textColor)),
                ],
              ),
              Icon(Icons.check_circle, color: textColor),
            ],
          ),
          const SizedBox(height: 16),
          Text(time, style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(count, style: TextStyle(color: textColor.withValues(alpha: 0.9))),
          const SizedBox(height: 4),
          Text(medicine, style: TextStyle(color: textColor.withValues(alpha: 0.9))),
          const SizedBox(height: 16),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: buttonColor,
              foregroundColor: buttonColor == Colors.white ? textoPreto : Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
            onPressed: () {},
            child: Text(buttonText),
          ),
        ],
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
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: roxo.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.shield, color: roxo),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Dica', style: TextStyle(fontWeight: FontWeight.bold, color: textoPreto)),
                SizedBox(height: 8),
                Text('Mantenha seus horários em dia para melhores resultados!', style: TextStyle(color: Colors.black54)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
