import 'package:aula_003/model/cep_model.dart';
import 'package:flutter/material.dart';

class Pagina3 extends StatefulWidget {
  const Pagina3({super.key, required this.cep});

  final CepModel cep;

  @override
  State<Pagina3> createState() => _Pagina3State();
}

class _Pagina3State extends State<Pagina3> {
  final _inputCidade = TextEditingController();

  void initState() {
    super.initState();
    _inputCidade.text = widget.cep.city;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: TextField(
            controller: _inputCidade,
            keyboardType: TextInputType.text,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Cidade',
            ),
          ),
        ),
      ),
    );
  }
}
