import 'package:flutter/material.dart';
import '../utils/cores.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.onOpenSection});

  final ValueChanged<int> onOpenSection;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Tela Inicial', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            _buildGreetingCard(context),
            const SizedBox(height: 24),
            _buildResumoCard(context),
            const SizedBox(height: 24),
            Text('Acompanhe sua saúde', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _buildFeatureGrid(context),
            const SizedBox(height: 24),
            _buildCallCard(context),
          ],
        ),
      ),
    );
  }

  Widget _buildGreetingCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cinzaClaro,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.white,
            child: const Icon(Icons.person, size: 30, color: roxo),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Olá, Paciente', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textoPreto)),
                SizedBox(height: 4),
                Text('Como está se sentindo today?', style: TextStyle(color: Colors.black54)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.notifications_none, color: roxo),
          ),
        ],
      ),
    );
  }

  Widget _buildResumoCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: roxo,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Seu resumo de hoje', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildResumoItem(Icons.check_circle, 'Check-in', 'concluído'),
              _buildResumoItem(Icons.inventory_2, 'Medicamentos', '1 Pendentes'),
              _buildResumoItem(Icons.calendar_today, 'Consultas', 'Próxima: 24/05'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildResumoItem(IconData icon, String title, String subtitle) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white, size: 24),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text(subtitle, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildFeatureGrid(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            _buildFeatureCard(context, Colors.purple.shade50, 'Exames e consultas', 'Conte como está se sentindo', Icons.calendar_month, () => onOpenSection(2)),
            const SizedBox(width: 12),
            _buildFeatureCard(context, Colors.green.shade50, 'Lembretes de medicação', 'Conte como está se sentindo', Icons.medication, () => onOpenSection(1)),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _buildFeatureCard(context, Colors.yellow.shade50, 'Check-in diário', 'Conte como está se sentindo', Icons.mood, () => onOpenSection(3)),
            const SizedBox(width: 12),
            _buildFeatureCard(context, Colors.blue.shade50, 'Evolução de saúde', 'Acompanhe seus indicadores', Icons.show_chart, () => onOpenSection(4)),
          ],
        ),
      ],
    );
  }

  Widget _buildFeatureCard(BuildContext context, Color color, String title, String subtitle, IconData icon, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: textoPreto, size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: textoPreto)),
                    const SizedBox(height: 6),
                    Text(subtitle, style: const TextStyle(color: Colors.black54, fontSize: 12)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCallCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: azulClaro,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Container(
            height: 64,
            width: 64,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(Icons.chat_bubble_outline, color: roxo, size: 30),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Fale com um médico', style: TextStyle(color: textoPreto, fontWeight: FontWeight.bold, fontSize: 16)),
                SizedBox(height: 6),
                Text('Chat ou vídeo chamada', style: TextStyle(color: Colors.black54)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
