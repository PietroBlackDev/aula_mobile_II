import 'package:aula_003/model/cep_model.dart';
import 'package:aula_003/pages/pagina2.dart';
import 'package:aula_003/pages/pagina3.dart';
import 'package:aula_003/shared/loading.dart';
import 'package:aula_003/shared/modal.dart';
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

  CepModel? cepModel;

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
        cepModel = CepModel.fromJson(response.data);

        _inputRua.text = cepModel!.address;
        _inputBairro.text = cepModel!.district;
        _inputCidade.text = cepModel!.city;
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
                    maxLength: 8,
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
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => Pagina2(title: ''),
                        ),
                      );
                    },
                    child: Text('CONSULTAR CNPJ ->'),
                  ),

                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      if (cepModel == null) {
                        return;
                      } else {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => Pagina3(cep: cepModel!),
                          ),
                        );
                      }
                    },
                    child: Text('VER MEU CEP ->'),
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
