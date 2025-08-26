import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class EdicaoPage extends StatefulWidget {
  const EdicaoPage({
    super.key,
    required this.prioridade,
    required this.titulo,
    required this.id,
  });

  final String prioridade;
  final String titulo;
  final int id;

  @override
  State<EdicaoPage> createState() => _EdicaoPageState();
}

class _EdicaoPageState extends State<EdicaoPage> {
  // void limparCampos() {
  //   _inputTitulo.clear();
  //       _inputTitulo.clear();
  // }

  String nomeCliente = '';
  final _formkey = GlobalKey<FormState>();
  String? _prioridadeSelecionada;

  final _inputPrioridade = TextEditingController();
  final _inputTitulo = TextEditingController();

  void quandoEditaCliente() async {
    final dio = Dio();
    var url = 'http://appwll.com.br/api/tarefas';
    int id = widget.id;

    var data = {
      'titulo': _inputTitulo.text,
      'prioridade': _prioridadeSelecionada,
      'id': id,
    };

    try {
      final response = await dio.put(
        url,
        data: data,
        options: Options(
          contentType:
              Headers
                  .formUrlEncodedContentType, // Define como x-www-form-urlencoded
        ),
      );

      Navigator.pop(context);
      setState(() {});
      print('Resposta: ${response.data}');
    } catch (e) {
      print('Erro ao enviar: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    String Titulo = widget.titulo;
    String Prioridade = widget.prioridade;
    _inputTitulo.text = Titulo;
    _inputPrioridade.text = Prioridade;

    return Scaffold(
      appBar: AppBar(title: Text('Tarefas')),
      backgroundColor: Colors.indigo[50],
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Form(
              key: _formkey,
              child: Column(
                children: [
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: 'Prioridade',
                      border: OutlineInputBorder(),
                    ),
                    value: _prioridadeSelecionada,
                    items:
                        ['Baixa', 'Media', 'Alta'].map((String valor) {
                          return DropdownMenuItem<String>(
                            value: valor,
                            child: Text(valor),
                          );
                        }).toList(),
                    onChanged: (String? novoValor) {
                      setState(() {
                        _prioridadeSelecionada = novoValor;
                      });
                    },
                    validator: (valor) {
                      if (valor == null || valor.isEmpty) {
                        return 'Selecione uma prioridade';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20),

                  TextFormField(
                    controller: _inputTitulo,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Titulo',
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      quandoEditaCliente();
                    },
                    child: Text('EDITAR DADOS'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
