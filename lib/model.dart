class Tarefa {
  String id;
  String descricao;
  bool feito;

  Tarefa(this.id, this.descricao, this.feito);

  factory Tarefa.fromJson(Map<String, dynamic> json) {
    return Tarefa(json['id'], json['title'], json['completed']);
  }
}
