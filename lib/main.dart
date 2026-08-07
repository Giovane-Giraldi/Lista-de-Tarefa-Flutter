import 'package:flutter/material.dart';
import 'exibir_tarefa.dart';
import 'provider.dart';
import 'package:provider/provider.dart';

void main() => runApp(
  MaterialApp(
    home: ChangeNotifierProvider(
      create: (_) => ListaTarefaProvider(),
      child: MyApp(),
    ),
  ),
);

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

//passei o widget tarefa para outro arquivo para organizar melhor o código

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    // Carrega as tarefas da API quando a tela abre
    Future.microtask(
      () => Provider.of<ListaTarefaProvider>(
        // ignore: use_build_context_synchronously
        context,
        listen: false,
      ).fetchTarefas(),
    );
  }

  bool mostrarCampo = false;
  final TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ListaTarefaProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 20.0),
                child: CircleAvatar(
                  radius: 60.0,
                  backgroundImage: AssetImage('assets/imagens/images.webp'),
                ),
              ),

              Text(
                'Welcome Giovane',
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
        backgroundColor: const Color(0xFF55847A),
        toolbarHeight: 240,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 15.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 05.0, left: 10.0),
              child: Row(
                children: [
                  Text(
                    'Todo Tasks.',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 21,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 1.0,
                  horizontal: 20.0,
                ),

                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  shadows: [
                    BoxShadow(
                      color: Color(0x3F000000),
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),

                child: RefreshIndicator(
                  onRefresh: () async {
                    await provider.fetchTarefas();
                  },
                  child: ListView(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          ElevatedButton(
                            // ignore: sort_child_properties_last
                            child: Icon(Icons.add, size: 16),

                            style: ElevatedButton.styleFrom(
                              shape: CircleBorder(
                                side: BorderSide(color: Colors.black),
                              ),

                              padding: EdgeInsets.all(12),
                              backgroundColor: Colors.black,
                              foregroundColor: Colors.white,
                            ),
                            onPressed: () {
                              showDialog(
                                context: context,

                                builder: (BuildContext context) {
                                  bool isLoading = false;
                                  return StatefulBuilder(
                                    builder: (context, setState) {
                                      final TextEditingController
                                      modalController = TextEditingController();

                                      return AlertDialog(
                                        backgroundColor: Colors.white,
                                        title: SizedBox(
                                          width: 300,
                                          child: Padding(
                                            padding: const EdgeInsets.all(2.0),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.end,
                                                  children: [
                                                    IconButton(
                                                      icon: Icon(Icons.close),
                                                      color: Colors.black,
                                                      onPressed: () {
                                                        Navigator.of(
                                                          context,
                                                        ).pop();
                                                      },
                                                    ),
                                                  ],
                                                ),
                                                Text(
                                                  "Nova Tarefa",
                                                  style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 21,
                                                    fontFamily: 'Poppins',
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        content: Padding(
                                          padding: const EdgeInsets.only(
                                            top: 5.0,
                                          ),
                                          child: TextField(
                                            controller: modalController,
                                            maxLines: null,
                                            keyboardType:
                                                TextInputType.multiline,
                                            decoration: InputDecoration(
                                              labelText: 'Nova Tarefa',
                                              hintText: 'Digite a nova tarefa',
                                              border: OutlineInputBorder(),
                                              hintStyle: TextStyle(
                                                fontFamily: 'Poppins',
                                                color: Colors.grey,
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: Colors.black,
                                                  width: 1,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        actions: [
                                          Row(
                                            children: [
                                              Expanded(
                                                child: ElevatedButton(
                                                  style:
                                                      ElevatedButton.styleFrom(
                                                        minimumSize: Size(
                                                          double.infinity,
                                                          43,
                                                        ),
                                                        side: const BorderSide(
                                                          color: Colors.black,
                                                        ),
                                                        backgroundColor:
                                                            Colors.white,
                                                        foregroundColor:
                                                            Colors.black,
                                                      ),
                                                  child: FittedBox(
                                                    fit: BoxFit.scaleDown,
                                                    child: Text(
                                                      "Cancelar",
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                      ),
                                                    ),
                                                  ),
                                                  onPressed: () {
                                                    Navigator.of(context).pop();
                                                  },
                                                ),
                                              ),
                                              SizedBox(width: 16),
                                              Expanded(
                                                child: ElevatedButton(
                                                  style:
                                                      ElevatedButton.styleFrom(
                                                        minimumSize: Size(
                                                          double.infinity,
                                                          43,
                                                        ),
                                                        backgroundColor:
                                                            Colors.black,
                                                        foregroundColor:
                                                            Colors.white,
                                                        disabledBackgroundColor:
                                                            Colors.black,
                                                        disabledForegroundColor:
                                                            Colors.white,
                                                      ),
                                                  child: FittedBox(
                                                    fit: BoxFit.scaleDown,
                                                    child: Text(
                                                      "Adicionar",
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                      ),
                                                      maxLines: 1,
                                                      softWrap: false,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                  onPressed: isLoading
                                                      ? null
                                                      : () async {
                                                          if (modalController
                                                              .text
                                                              .isNotEmpty) {
                                                            setState(() {
                                                              isLoading = true;
                                                            });
                                                            await provider
                                                                .adicionarTarefa(
                                                                  modalController
                                                                      .text,
                                                                );
                                                            // ignore: use_build_context_synchronously
                                                            Navigator.pop(
                                                              context,
                                                            );
                                                          }
                                                        },
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                },
                              );
                            },
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 10.0),
                        child: Column(
                          children: provider.tarefas
                              .map((tarefa) => ExibirTarefa(tarefa: tarefa))
                              .toList(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
