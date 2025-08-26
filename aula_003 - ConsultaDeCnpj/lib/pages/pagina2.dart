import 'package:aula_003/model/cnpj_model.dart';
import 'package:aula_003/shared/loading.dart';
import 'package:aula_003/shared/modal.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class Pagina2 extends StatefulWidget {
  const Pagina2({super.key, required this.title});

  final String title;

  @override
  State<Pagina2> createState() => _Pagina2State();
}

class _Pagina2State extends State<Pagina2> {
  void limparCampos() {
    _inputCep.clear();
    _inputNumero.clear();
    _inputNome.clear();
    _inputBairro.clear();
    _inputCidade.clear();
    _inputLogradouro.clear();
  }

  String nomeCliente = '';
  final _formkey = GlobalKey<FormState>();

  final _inputCnpj = TextEditingController();
  final _inputCep = TextEditingController();
  final _inputBairro = TextEditingController();
  final _inputNumero = TextEditingController();
  final _inputCidade = TextEditingController();
  final _inputLogradouro = TextEditingController();
  final _inputNome = TextEditingController();

  void consultaCnpj(String cnpj) async {
    try {
      Loading.show(context, mensagem: 'consultando CNPJ ...');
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

      final response = await dio.get(
        'https://brasilapi.com.br/api/cnpj/v1/$cnpj',
      );

      if (response.statusCode == 200) {
        CnpjModel cnpj = CnpjModel.fromJson(response.data);

        _inputCep.text = cnpj.cep;
        _inputNumero.text = cnpj.numero;
        _inputNome.text = cnpj.razaoSocial;
        _inputLogradouro.text = cnpj.logradouro;
        _inputBairro.text = cnpj.bairro;
        _inputCidade.text = cnpj.municipio;
      } else {
        showModalErro(context, 'Cnpj não encotrado');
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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Form(
                key: _formkey,
                child: Column(
                  children: [
                    SizedBox(height: 80),
                    TextFormField(
                      controller: _inputCnpj,
                      obscureText: false,
                      maxLength: 14,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'CNPJ',
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        if (_formkey.currentState!.validate()) {
                          consultaCnpj(_inputCnpj.text.toString());
                        }
                      },
                      child: Text('CONSULTAR'),
                    ),
                    SizedBox(height: 20),

                    TextFormField(
                      controller: _inputCep,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'CEP',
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
                      controller: _inputNumero,
                      maxLines: 1,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Numero',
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

                    TextFormField(
                      controller: _inputLogradouro,
                      maxLines: 1,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Logradouro',
                      ),
                    ),
                    SizedBox(height: 20),

                    TextFormField(
                      controller: _inputNome,
                      maxLines: 1,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Nome',
                      ),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text('<- CONSULTAR CEP'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
