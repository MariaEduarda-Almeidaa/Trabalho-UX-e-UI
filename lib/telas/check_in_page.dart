import 'package:flutter/material.dart';
import '../model/checkin.dart';
import '../utils/cores.dart';
import '../widget/mood_button.dart';

class CheckInPage extends StatefulWidget {
  const CheckInPage({super.key});

  @override
  State<CheckInPage> createState() => _CheckInPageState();
}

class _CheckInPageState extends State<CheckInPage> {
  String humorSelecionado = '';
  String emojiSelecionado = '';

  final observacaoController = TextEditingController();

  final List<String> sintomas = [
    'Dor de cabeça',
    'Cansaço',
    'Ansiedade',
    'Dor muscular',
    'Insônia',
    'Náusea',
  ];

  final List<String> sintomasSelecionados = [];
  final List<CheckIn> historico = [];

  void selecionarHumor(String humor, String emoji) {
    setState(() {
      humorSelecionado = humor;
      emojiSelecionado = emoji;
    });
  }

  void alternarSintoma(String sintoma) {
    setState(() {
      if (sintomasSelecionados.contains(sintoma)) {
        sintomasSelecionados.remove(sintoma);
      } else {
        sintomasSelecionados.add(sintoma);
      }
    });
  }

  void salvarCheckIn() {
    if (humorSelecionado.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecione como você está se sentindo')),
      );
      return;
    }

    setState(() {
      historico.add(
        CheckIn(
          humor: humorSelecionado,
          emoji: emojiSelecionado,
          sintomas: List.from(sintomasSelecionados),
          observacao: observacaoController.text,
        ),
      );

      humorSelecionado = '';
      emojiSelecionado = '';
      sintomasSelecionados.clear();
      observacaoController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Check-in salvo com sucesso!')),
    );
  }

  @override
  void dispose() {
    observacaoController.dispose();
    super.dispose();
  }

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
              children: [
                MoodButton(
                  label: 'Muito Bom',
                  emoji: '😄',
                  selected: humorSelecionado == 'Muito Bom',
                  onTap: () => selecionarHumor('Muito Bom', '😄'),
                ),
                MoodButton(
                  label: 'Bem',
                  emoji: '🙂',
                  selected: humorSelecionado == 'Bem',
                  onTap: () => selecionarHumor('Bem', '🙂'),
                ),
                MoodButton(
                  label: 'Mais ou menos',
                  emoji: '😐',
                  selected: humorSelecionado == 'Mais ou menos',
                  onTap: () => selecionarHumor('Mais ou menos', '😐'),
                ),
                MoodButton(
                  label: 'Muito mal',
                  emoji: '☹️',
                  selected: humorSelecionado == 'Muito mal',
                  onTap: () => selecionarHumor('Muito mal', '☹️'),
                ),
              ],
            ),

            const SizedBox(height: 24),
            const Text('Sintomas', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 12),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: sintomas.map((sintoma) {
                final selecionado = sintomasSelecionados.contains(sintoma);

                return ChoiceChip(
                  label: Text(sintoma),
                  selected: selecionado,
                  selectedColor: roxo.withValues(alpha: 0.18),
                  backgroundColor: Colors.grey.shade100,
                  side: BorderSide(
                    color: selecionado ? roxo : Colors.transparent,
                  ),
                  onSelected: (_) => alternarSintoma(sintoma),
                );
              }).toList(),
            ),

            const SizedBox(height: 20),
            const Text('Observações', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),

            TextField(
              controller: observacaoController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'Conte mais sobre como está se sentindo',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide(color: Colors.grey.shade200),
                ),
              ),
            ),

            const SizedBox(height: 24),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: roxo,
                minimumSize: const Size.fromHeight(56),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              onPressed: salvarCheckIn,
              child: const Text('Salvar check-in'),
            ),

            const SizedBox(height: 24),

            if (historico.isNotEmpty)
              const Text('Histórico', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),

            const SizedBox(height: 12),

            ...historico.map((item) {
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: cinzaClaro,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    Text(item.emoji, style: const TextStyle(fontSize: 28)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        '${item.humor}\nSintomas: ${item.sintomas.isEmpty ? 'Nenhum' : item.sintomas.join(', ')}',
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}