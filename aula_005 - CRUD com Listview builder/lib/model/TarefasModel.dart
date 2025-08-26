class Tarefasmodel {
  String titulo = '';
  String prioridade = '';
  int registro = 0;
  int id = 0;

  Tarefasmodel();

  Tarefasmodel.fromJson(Map<String, dynamic> json) {
    titulo = json['titulo'];
    prioridade = json['prioridade'];
    registro = json['registro'];
    id = json['id'];
  }
}
