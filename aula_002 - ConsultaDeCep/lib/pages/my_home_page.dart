import 'package:aula_002/shared/loading.dart';
import 'package:aula_002/shared/modal.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  void limparCampos() {
    _inputBairro.clear();
    _inputCidade.clear();
    _inputRua.clear();
  }

  String nomeCliente = '';
  final _formkey = GlobalKey<FormState>();

  final _inputCep = TextEditingController();
  final _inputRua = TextEditingController();
  final _inputBairro = TextEditingController();
  final _inputCidade = TextEditingController();

  void consultaCep(String cep) async {
    try {
      Loading.show(context, mensagem: 'consultando CEP ...');
      limparCampos();
      Dio dio = Dio(
        BaseOptions(
          connectTimeout: Duration(seconds: 30),
          receiveTimeout: Duration(seconds: 120),
          sendTimeout: Duration(seconds: 30),
          validateStatus: (status) {
            return status! < 500;
          },
        ),
      );

      final response = await dio.get('https://cep.awesomeapi.com.br/json/$cep');

      if (response.statusCode == 200) {
        _inputRua.text = response.data['address'];
        _inputBairro.text = response.data['district'];
        _inputCidade.text = response.data['city'];
      } else {
        showModalErro(context, 'CEP não encotrado');
      }

      Loading.hide();
    } catch (e) {
      Loading.hide();
      if (e.toString().contains('Failed host lookup')) {
        showModalErro(context, 'Verifique sua conexão com a internet');
      }

      showModalErro(context, e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo[50],
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Form(
              key: _formkey,
              child: Column(
                children: [
                  SizedBox(height: 80),
                  TextFormField(
                    controller: _inputCep,
                    obscureText: false,
                    maxLength: 100,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'CEP',
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (_formkey.currentState!.validate()) {
                        consultaCep(_inputCep.text.toString());
                      }
                    },
                    child: Text('CONSULTAR'),
                  ),
                  SizedBox(height: 20),

                  TextFormField(
                    controller: _inputRua,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'rua',
                    ),
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    controller: _inputBairro,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Bairro',
                    ),
                  ),
                  SizedBox(height: 20),

                  TextFormField(
                    controller: _inputCidade,
                    maxLines: 1,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'cidade',
                    ),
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
