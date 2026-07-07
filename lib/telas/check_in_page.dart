import 'package:flutter/material.dart';
import '../utils/cores.dart';

class CheckInPage extends StatelessWidget {
  const CheckInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: textoPreto,
        title: const Text('Check-in diário'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Como você está se sentindo hoje?', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 8),
            const Text('Selecione como está seu bem-estar', style: TextStyle(color: Colors.black54)),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildMoodButton('Muito Bom', '😄', true),
                _buildMoodButton('Bem', '🙂', false),
                _buildMoodButton('Mais ou menos', '😐', false),
                _buildMoodButton('Muito mal', '☹️', false),
              ],
            ),
            const SizedBox(height: 24),
            const Text('Sintomas', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: const [
                _SymptomChip(label: 'Dor de cabeça'),
                _SymptomChip(label: 'Cansaço'),
                _SymptomChip(label: 'Ansiedade'),
                _SymptomChip(label: 'Dor muscular'),
                _SymptomChip(label: 'Insônia'),
                _SymptomChip(label: 'Náusea'),
              ],
            ),
            const SizedBox(height: 10),
            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add, color: roxo),
              label: const Text('Adicionar outro', style: TextStyle(color: roxo)),
            ),
            const SizedBox(height: 20),
            const Text('Observações', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: const Text('Conte mais sobre como está se sentindo', style: TextStyle(color: Colors.black45)),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: roxo,
                minimumSize: const Size.fromHeight(56),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              onPressed: () {},
              child: const Text('Salvar check-in'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMoodButton(String label, String emoji, bool selected) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: selected ? roxo.withValues(alpha: 0.14) : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(18),
          border: selected ? Border.all(color: roxo) : null,
        ),
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 8),
            Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

class _SymptomChip extends StatelessWidget {
  const _SymptomChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label, style: const TextStyle(fontSize: 13)),
      backgroundColor: Colors.grey.shade100,
      side: const BorderSide(color: Colors.transparent),
    );
  }
}
