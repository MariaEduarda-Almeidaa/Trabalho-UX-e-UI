import 'package:flutter/material.dart';
import '../model/medicamento.dart';
import '../utils/cores.dart';

class MedicamentoCard extends StatelessWidget {
  const MedicamentoCard({
    super.key,
    required this.medicamento,
    required this.onTomado,
  });

  final Medicamento medicamento;
  final VoidCallback onTomado;

  @override
  Widget build(BuildContext context) {
    final tomado = medicamento.tomado;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: tomado ? verdeClaro : vermelhoClaro,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(
                  tomado ? Icons.check_circle_outline : Icons.notifications_active,
                  color: roxo,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  medicamento.titulo,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: textoPreto,
                  ),
                ),
              ),
              Icon(tomado ? Icons.check_circle : Icons.access_time),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            medicamento.horario,
            style: const TextStyle(
              color: textoPreto,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(medicamento.quantidade),
          const SizedBox(height: 4),
          Text(medicamento.nome),
          const SizedBox(height: 16),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: tomado ? Colors.green : roxo,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            onPressed: tomado ? null : onTomado,
            child: Text(tomado ? 'Tomado' : 'Marcar como tomado'),
          ),
        ],
      ),
    );
  }
}