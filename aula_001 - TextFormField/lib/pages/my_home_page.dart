import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String nomeCliente = '';
  final _formkey = GlobalKey<FormState>();

  final _inputNome = TextEditingController();
  final _inputIdade = TextEditingController();
  final _inputCPF = TextEditingController();
  final _inputCNPJ = TextEditingController();
  final _inputSexo = TextEditingController();

  final _resultados = TextEditingController();

  void CopiarValores() {
    _resultados.text =
        'O nome é:${_inputNome.text} \n A Idade é: ${_inputIdade.text} \n O CPF é: ${_inputCPF.text} \n O CNPJ é: ${_inputCNPJ.text} \n O Sexo é: ${_inputSexo.text}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.indigo[50],
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: _formkey,
            child: Column(
              children: [
                SizedBox(height: 80),
                TextFormField(
                  controller: _inputNome,
                  obscureText: false,
                  maxLength: 100,
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Nome do Usuario',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'POE ALGO AE IRMAO';
                    }
                    if (value.length < 10) {
                      return 'Precisa ter mais de 10 digitos';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: _inputIdade,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Idade do Usuario',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'POE ALGO AE IRMAO';
                    }
                    if (int.tryParse(value)! < 18) {
                      return 'tem de ser maior de 18';
                    }
                    if (int.tryParse(value)! > 30) {
                      return 'tem de ter MENOS DE 30 ANOS';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                TextFormField(
                  maxLength: 20,
                  controller: _inputCPF,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'CPF do Usuario',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'POE ALGO AE IRMAO';
                    }
                    if (value.length != 11) {
                      return 'tem de ter 11 digitos';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: _inputCNPJ,
                  maxLength: 20,
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'CNPJ do Usuario',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'POE ALGO AE IRMAO';
                    }
                    if (value.length != 14) {
                      return 'tem de ter 14 digitos';
                    }
                    final alphanumericRegex = RegExp(r'^[a-zA-Z0-9]+$');
                    if (!alphanumericRegex.hasMatch(value)) {
                      return 'Por favor, insira apenas letras e números.';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: _inputSexo,
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Sexo do Usuario',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'POE ALGO AE IRMAO';
                    }
                    if (value != 'M' && value != 'F') {
                      return 'precisa ser M ou F';
                    }
                    return null;
                  },
                ),
                ElevatedButton(
                  onPressed: () {
                    if (_formkey.currentState!.validate()) {
                      CopiarValores();
                    }
                  },
                  child: Text('OI'),
                ),

                TextFormField(
                  controller: _resultados,
                  maxLines: 5,
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Resultados',
                  ),
                ),

                // SizedBox(height: 120),
                // TextField(
                //   obscureText: true,
                //   maxLength: 20,
                //   keyboardType: TextInputType.text,
                //   decoration: InputDecoration(
                //     border: OutlineInputBorder(),
                //     labelText: 'Nome do Usuario',
                //   ),
                //   onChanged: (value) => {nomeCliente = value},
                // ),
                // SizedBox(height: 40),
                // TextField(
                //   keyboardType: TextInputType.emailAddress,
                //   decoration: InputDecoration(
                //     border: OutlineInputBorder(),
                //     labelText: 'Email do cliente',
                //     prefixIcon: Icon(Icons.email),
                //     suffixIcon: Icon(Icons.warning, color: Colors.red),
                //   ),
                // ),
                // SizedBox(height: 40),
                // TextField(
                //   readOnly: true,
                //   keyboardType: TextInputType.number,
                //   decoration: InputDecoration(
                //     filled: true,
                //     fillColor: Colors.grey[200],
                //     border: OutlineInputBorder(),
                //     labelText: 'Telefone do cliente',
                //   ),
                // ),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: FloatingActionButton(
                    onPressed: () {
                      print('nome do cliente é $nomeCliente');
                    },
                    tooltip: 'Increment',
                    child: Icon(Icons.add_call),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
