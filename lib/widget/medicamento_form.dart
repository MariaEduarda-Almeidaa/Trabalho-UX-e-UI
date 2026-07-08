import 'package:flutter/material.dart';
import '../model/medicamento.dart';
import '../utils/cores.dart';

class MedicamentoForm extends StatefulWidget {
  const MedicamentoForm({super.key, required this.onSalvar});

  final Function(Medicamento) onSalvar;

  @override
  State<MedicamentoForm> createState() => _MedicamentoFormState();
}

class _MedicamentoFormState extends State<MedicamentoForm> {
  final tituloController = TextEditingController();
  final horarioController = TextEditingController();
  final quantidadeController = TextEditingController();
  final nomeController = TextEditingController();

  void salvar() {
    if (tituloController.text.isEmpty ||
        horarioController.text.isEmpty ||
        quantidadeController.text.isEmpty ||
        nomeController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Preencha todos os campos')),
      );
      return;
    }

    widget.onSalvar(
      Medicamento(
        titulo: tituloController.text,
        horario: horarioController.text,
        quantidade: quantidadeController.text,
        nome: nomeController.text,
      ),
    );

    Navigator.pop(context);
  }

  Widget campo(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  @override
  void dispose() {
    tituloController.dispose();
    horarioController.dispose();
    quantidadeController.dispose();
    nomeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Novo medicamento'),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      content: SingleChildScrollView(
        child: Column(
          children: [
            campo('Título', tituloController),
            const SizedBox(height: 12),
            campo('Horário', horarioController),
            const SizedBox(height: 12),
            campo('Quantidade', quantidadeController),
            const SizedBox(height: 12),
            campo('Medicamento', nomeController),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: roxo),
          onPressed: salvar,
          child: const Text('Salvar'),
        ),
      ],
    );
  }
}