import 'package:aula_005/model/TarefasModel.dart';
import 'package:aula_005/pages/edicao_page.dart';
import 'package:aula_005/shared/loading.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final _formkey = GlobalKey<FormState>();
  final _inputPrioridade = TextEditingController();
  final _inputTitulo = TextEditingController();

  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      consultaPosts();
    });
  }

  List<Tarefasmodel> listaPosts = [];

  void consultaPosts() async {
    try {
      Loading.show(context, mensagem: 'consultando Dados ...');

      listaPosts.clear();
      String url = 'http://appwll.com.br/api/tarefas';

      Dio dio = Dio(
        BaseOptions(
          connectTimeout: Duration(seconds: 20),
          receiveTimeout: Duration(seconds: 30),
          validateStatus: (status) {
            return status! < 500;
          },
        ),
      );

      Response response = await dio.get(url);

      var data = response.data;

      if (response.statusCode == 200) {
        setState(() {
          listaPosts =
              (data as List)
                  .map((post) => Tarefasmodel.fromJson(post))
                  .toList();
        });
        Loading.hide();
      }
    } catch (e) {
      print(e);
      Loading.hide();
    }
    Loading.hide();
  }

  Future<bool> deletaPosts(id) async {
    try {
      Loading.show(context, mensagem: 'consultando Dados ...');

      String url = 'http://appwll.com.br/api/tarefas/$id';

      Dio dio = Dio(
        BaseOptions(
          connectTimeout: Duration(seconds: 20),
          receiveTimeout: Duration(seconds: 30),
          validateStatus: (status) {
            return status! < 500;
          },
        ),
      );

      Response response = await dio.delete(url);

      if (response.statusCode == 202) {
        Loading.hide();
        return true;
      }
    } catch (e) {
      print(e);
      Loading.hide();
    }
    Loading.hide();
    return false;
  }

  void quandoGravaCliente() async {
    if (_formkey.currentState!.validate()) {
      var url = 'http://appwll.com.br/api/tarefas';

      var formData = FormData.fromMap({
        'titulo': _inputTitulo.text,
        'prioridade': _inputPrioridade.text,
      });

      try {
        Dio dio = Dio(
          BaseOptions(
            connectTimeout: Duration(seconds: 5),
            receiveTimeout: Duration(seconds: 5),
            validateStatus: (status) => status! < 500,
          ),
        );

        Response response = await dio.post(url, data: formData);

        if (response.statusCode == 201) {
          print('Dados inseridos com sucesso!');
          consultaPosts();
          _inputPrioridade.clear();
          _inputTitulo.clear();
          Navigator.pop(context);
        } else {
          print('Erro: ${response.data['message']}');
        }
      } catch (e) {
        print('Erro na requisição: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Tarefas ${listaPosts.length.toString()}"),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            tooltip: 'Recarregar',
            onPressed: consultaPosts,
          ),
        ],
      ),
      backgroundColor: Colors.indigo[50],
      body: RefreshIndicator(
        onRefresh: () async => consultaPosts(),
        child: Center(
          child: ListView.builder(
            itemCount: listaPosts.length,
            itemBuilder: (context, index) {
              var tarefa = listaPosts[index];
              var cor = Colors.pink;
              if (tarefa.prioridade.toUpperCase() == "ALTA") {
                cor = Colors.red;
              } else if (tarefa.prioridade.toUpperCase() == "MEDIA" ||
                  tarefa.prioridade.toUpperCase() == "MÉDIA") {
                cor = Colors.yellow;
              } else {
                cor = Colors.green;
              }
              String item = tarefa.id.toString();
              return Dismissible(
                key: Key(item),
                direction: DismissDirection.endToStart,
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Icon(Icons.delete, color: Colors.white),
                ),
                onDismissed: (direction) async {
                  var sucesso = await deletaPosts(tarefa.id);

                  if (sucesso) {
                    listaPosts.removeAt(index);
                  }
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('$item removido')));
                },
                child: Padding(
                  padding: const EdgeInsets.all(1.0),
                  child: ListTile(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder:
                              (context) => EdicaoPage(
                                prioridade: listaPosts[index].prioridade,
                                titulo: listaPosts[index].titulo,
                                id: listaPosts[index].id,
                              ),
                        ),
                      );
                    },
                    leading: Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(color: cor),
                      child: Center(
                        child: Text(
                          listaPosts[index].prioridade.toUpperCase(),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    tileColor: Colors.white,
                    title: Text(
                      listaPosts[index].titulo,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    subtitle: Text(listaPosts[index].id.toString()),
                  ),
                ),
              );
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return SingleChildScrollView(
                child: AlertDialog(
                  title: Row(
                    spacing: 10,
                    children: [
                      Icon(Icons.error, color: Colors.green),
                      const Text(
                        'Adicionar Tarefas',
                        style: TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  content: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Form(
                        key: _formkey,
                        child: Column(
                          children: [
                            TextFormField(
                              controller: _inputPrioridade,
                              obscureText: false,
                              keyboardType: TextInputType.text,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(),
                                labelText: 'Prioridade do Chamado',
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'POE ALGO AE IRMAO';
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 20),
                            TextFormField(
                              controller: _inputTitulo,
                              obscureText: false,
                              keyboardType: TextInputType.text,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(),
                                labelText: 'Titulo do Chamado',
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'POE ALGO AE IRMAO';
                                }
                                return null;
                              },
                            ),

                            SizedBox(height: 20),
                            Row(
                              spacing: 5,
                              children: [
                                ElevatedButton(
                                  onPressed: () {
                                    _inputPrioridade.clear();
                                    _inputTitulo.clear();
                                    Navigator.pop(context);
                                  },
                                  child: Text('CANCELAR'),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    if (_formkey.currentState!.validate()) {
                                      quandoGravaCliente();
                                    }
                                  },
                                  child: Text('CADASTRAR'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
