import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'model.dart';

class ListaTarefaProvider extends ChangeNotifier {
  List<Tarefa> _tarefas = [];
  bool _isLoading = false;

  List<Tarefa> get tarefas => _tarefas;
  bool get isLoading => _isLoading;

  Future<void> fetchTarefas() async {
    _isLoading = true;

    final url = Uri.parse('https://69b830f3ffbcd0286097794c.mockapi.io/todos/');
    final response = await http.get(
      url,
      headers: {'Accept': 'application/json'},
    );
    debugPrint('Response status: ${response.statusCode}');
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      _tarefas = data.map((json) => Tarefa.fromJson(json)).toList();
    } else {
      debugPrint('Erro ao buscar tarefas: ${response.statusCode}');
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> toggleTarefa(String id) async {
    final localTarefa = tarefas.firstWhere((t) => t.id == id);

    debugPrint("Passou");
    final novoValor = !localTarefa.feito;
    final url = Uri.parse(
      'https://69b830f3ffbcd0286097794c.mockapi.io/todos/$id',
    );
    try {
      final response = await http.put(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'completed': novoValor}),
      );
      debugPrint("novoValor: $novoValor");
      if (response.statusCode >= 200 && response.statusCode < 300) {
        debugPrint("tarefa atualizada");
        localTarefa.feito = novoValor;
      } else {
        //debugPrint('Erro: ${response.statusCode}');
      }
    } catch (e) {
      //debugPrint('Erro: $e');
    }
    notifyListeners();
  }

  Future<void> deletarTarefa(String id) async {
    _isLoading = true;
    notifyListeners();
    final url = Uri.parse(
      'https://69b830f3ffbcd0286097794c.mockapi.io/todos/$id',
    );

    try {
      final response = await http.delete(
        url,
        headers: {'Content-Type': 'application/json'},
      );
      if (response.statusCode == 200 || response.statusCode == 204) {
        debugPrint("deletada");

        _tarefas.removeWhere((t) => t.id == id);
        notifyListeners();
      } else {
        debugPrint('Erro ao deletar tarefa: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Erro: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> adicionarTarefa(String titulo) async {
    _isLoading = true;
    notifyListeners();

    final url = Uri.parse('https://69b830f3ffbcd0286097794c.mockapi.io/todos/');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'title': titulo, 'completed': false}),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        final data = json.decode(response.body);
        _tarefas.add(Tarefa.fromJson(data));
      } else {
        debugPrint('Erro ao adicionar tarefa: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Erro: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> editarTarefa(String id, String novaDescricao) async {
    final localTarefa = tarefas.firstWhere((t) => t.id == id);

    final url = Uri.parse(
      'https://69b830f3ffbcd0286097794c.mockapi.io/todos/$id',
    );
    try {
      final response = await http.put(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'title': novaDescricao}),
      );
      debugPrint("novaDescricao: $novaDescricao");
      if (response.statusCode >= 200 && response.statusCode < 300) {
        debugPrint("Tarefa atualizada");
        localTarefa.descricao = novaDescricao;
      } else {
        debugPrint('Erro ao editar tarefa: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Erro: $e');
    }
    notifyListeners();
  }
}
