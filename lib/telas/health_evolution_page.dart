import 'package:flutter/material.dart';
import '../utils/cores.dart';

class HealthEvolutionPage extends StatelessWidget {
  const HealthEvolutionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: textoPreto,
        title: const Text('Evolução da saúde'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPeriodSelector(),
            const SizedBox(height: 20),
            _buildIndicatorCard('Pressão arterial', '120/80', 'mmHg', Colors.purple.shade50),
            const SizedBox(height: 16),
            _buildIndicatorCard('Glicemia', '98', 'mg/dL', Colors.green.shade50),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(child: _buildMetricCard('Peso', '72,5 kg', '+1,2 kg', Colors.white)),
                const SizedBox(width: 12),
                Expanded(child: _buildMetricCard('IMC', '24,3', '+0,8', Colors.white)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPeriodSelector() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
      child: Row(
        children: [
          _buildPeriodButton('7 dias', false),
          _buildPeriodButton('30 dias', true),
          _buildPeriodButton('3 meses', false),
        ],
      ),
    );
  }

  Widget _buildPeriodButton(String label, bool selected) {
    return Expanded(
      child: Container(
        height: 42,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: selected ? roxo : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        alignment: Alignment.center,
        child: Text(label, style: TextStyle(color: selected ? Colors.white : Colors.black54, fontWeight: FontWeight.w600)),
      ),
    );
  }

  Widget _buildIndicatorCard(String title, String value, String unit, Color background) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: textoPreto)),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(value, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: textoPreto)),
              const SizedBox(width: 8),
              Text(unit, style: const TextStyle(color: Colors.black54)),
            ],
          ),
          const SizedBox(height: 20),
          _buildTimelinePlaceholder(),
        ],
      ),
    );
  }

  Widget _buildTimelinePlaceholder() {
    return Column(
      children: [
        Container(height: 120, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20))),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text('20/04', style: TextStyle(fontSize: 12, color: Colors.black45)),
            Text('18/05', style: TextStyle(fontSize: 12, color: Colors.black45)),
          ],
        ),
      ],
    );
  }

  Widget _buildMetricCard(String title, String value, String change, Color color) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: textoPreto, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: textoPreto)),
          const SizedBox(height: 8),
          Text(change, style: const TextStyle(color: Colors.green)),
        ],
      ),
    );
  }
}
