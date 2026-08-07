import 'package:flutter/material.dart';
import 'package:lista_de_tarefas/provider.dart';
import 'package:provider/provider.dart';
import 'model.dart';

class ExibirTarefa extends StatefulWidget {
  final Tarefa tarefa;
  const ExibirTarefa({super.key, required this.tarefa});

  @override
  State<ExibirTarefa> createState() => _ExibirTarefaState();
}

class _ExibirTarefaState extends State<ExibirTarefa> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Consumer<ListaTarefaProvider>(
            builder: (context, provider, _) {
              final tarefa = provider.tarefas.firstWhere(
                (t) => t.id == widget.tarefa.id,
              );
              return Row(
                children: [
                  Checkbox(
                    value: tarefa.feito,
                    onChanged: (value) {
                      debugPrint("Checkbox changed: $value");
                      provider.toggleTarefa(tarefa.id);
                    },
                  ),

                  Flexible(
                    child: TextButton(
                      onPressed: () {
                        final controller = TextEditingController(
                          text: tarefa.descricao,
                        );
                        showDialog(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                              backgroundColor: Colors.white,
                              title: SizedBox(
                                width: 300,
                                child: Padding(
                                  padding: const EdgeInsets.all(2.0),

                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          IconButton(
                                            icon: Icon(Icons.close),
                                            color: Colors.black,
                                            //iconSize: 24,
                                            onPressed: () {
                                              Navigator.of(context).pop();
                                            },
                                          ),
                                        ],
                                      ),
                                      Text(
                                        textAlign: TextAlign.center,
                                        'Editar Tarefa',
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black,
                                          fontSize: 21,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              content: TextField(
                                controller: controller,
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(),
                                  hintText: 'Edite a tarefa',
                                ),
                                maxLines: null,
                              ),
                              actions: [
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Expanded(
                                      child: TextButton(
                                        style: TextButton.styleFrom(
                                          side: BorderSide(color: Colors.black),
                                          backgroundColor: Colors.white,
                                          foregroundColor: Colors.black,
                                        ),
                                        onPressed: () {
                                          Navigator.of(context).pop();
                                        },
                                        child: Text(
                                          'Fechar',
                                          style: TextStyle(fontSize: 14),
                                          maxLines: 1,
                                          softWrap: false,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 16),
                                    Expanded(
                                      child: TextButton(
                                        style: TextButton.styleFrom(
                                          backgroundColor: Colors.black,
                                          foregroundColor: Colors.white,
                                        ),
                                        onPressed: () {
                                          provider.editarTarefa(
                                            tarefa.id,
                                            controller.text,
                                          );
                                          debugPrint(
                                            'Tarefa editada: ${controller.text}',
                                          );

                                          Navigator.of(context).pop();
                                        },
                                        child: Text(
                                          'Confirmar',
                                          style: TextStyle(fontSize: 14),
                                          maxLines: 1,
                                          softWrap: false,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 16),
                                  ],
                                ),
                              ],
                            );
                          },
                        );
                      },
                      child: Text(
                        tarefa.descricao,
                        softWrap: true,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        IconButton(
          onPressed: () async {
            await Provider.of<ListaTarefaProvider>(
              context,
              listen: false,
            ).deletarTarefa(widget.tarefa.id);
            debugPrint('ID: ${widget.tarefa.id}');
          },
          icon: const Icon(Icons.clear, color: Colors.grey, size: 18),
        ),
      ],
    );
  }
}
