import 'package:flutter/material.dart';
import '../model/consulta.dart';
import '../utils/cores.dart';

class ConsultaForm extends StatefulWidget {
  const ConsultaForm({super.key, required this.onSalvar});

  final Function(Consulta) onSalvar;

  @override
  State<ConsultaForm> createState() => _ConsultaFormState();
}

class _ConsultaFormState extends State<ConsultaForm> {
  final nomeController = TextEditingController();
  final profissionalController = TextEditingController();
  final dataController = TextEditingController();
  final horarioController = TextEditingController();
  final localController = TextEditingController();

  void salvar() {
    if (nomeController.text.isEmpty ||
        profissionalController.text.isEmpty ||
        dataController.text.isEmpty ||
        horarioController.text.isEmpty ||
        localController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Preencha todos os campos')),
      );
      return;
    }

    widget.onSalvar(
      Consulta(
        nome: nomeController.text,
        profissional: profissionalController.text,
        data: dataController.text,
        horario: horarioController.text,
        local: localController.text,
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
    nomeController.dispose();
    profissionalController.dispose();
    dataController.dispose();
    horarioController.dispose();
    localController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Nova consulta/exame'),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      content: SingleChildScrollView(
        child: Column(
          children: [
            campo('Nome', nomeController),
            const SizedBox(height: 12),
            campo('Médico ou laboratório', profissionalController),
            const SizedBox(height: 12),
            campo('Data', dataController),
            const SizedBox(height: 12),
            campo('Horário', horarioController),
            const SizedBox(height: 12),
            campo('Local', localController),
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