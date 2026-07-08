class Medicamento {
  String titulo;
  String horario;
  String quantidade;
  String nome;
  bool tomado;

  Medicamento({
    required this.titulo,
    required this.horario,
    required this.quantidade,
    required this.nome,
    this.tomado = false,
  });
}