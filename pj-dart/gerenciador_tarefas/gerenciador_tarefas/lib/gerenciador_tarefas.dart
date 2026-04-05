int calculate() {
  return 6 * 7;
}
class Tarefa {
  int id;
  String titulo;
  String descricao;
  bool concluida;

  Tarefa(this.id, this.titulo, this.descricao, {this.concluida = false});

  void marcarConcluida() {
    concluida = true;
  }

  void desmarcar() {
    concluida = false;
  }

  @override
  String toString() {
    return "$id - $titulo (${concluida ? "✔" : "❌"})";
  }
}
import 'tarefa.dart';

class GerenciadorDeTarefas {
  List<Tarefa> tarefas = [];
  int contador = 1;

  void adicionarTarefa(String titulo, String descricao) {
    tarefas.add(Tarefa(contador++, titulo, descricao));
  }

  void listarTarefas() {
    if (tarefas.isEmpty) {
      print("Nenhuma tarefa cadastrada.");
      return;
    }

    for (var t in tarefas) {
      print(t);
    }
  }

  void editarTarefa(int id, String novoTitulo, String novaDescricao) {
    var tarefa = tarefas.firstWhere(
      (t) => t.id == id,
      orElse: () => Tarefa(0, "", ""),
    );

    if (tarefa.id != 0) {
      tarefa.titulo = novoTitulo;
      tarefa.descricao = novaDescricao;
    } else {
      print("Tarefa não encontrada.");
    }
  }

  void excluirTarefa(int id) {
    tarefas.removeWhere((t) => t.id == id);
  }

  void alternarStatus(int id) {
    var tarefa = tarefas.firstWhere(
      (t) => t.id == id,
      orElse: () => Tarefa(0, "", ""),
    );

    if (tarefa.id != 0) {
      tarefa.concluida = !tarefa.concluida;
    } else {
      print("Tarefa não encontrada.");
    }
  }
}