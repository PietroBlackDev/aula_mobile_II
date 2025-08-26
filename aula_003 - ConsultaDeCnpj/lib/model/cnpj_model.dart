class CnpjModel {
  String cnpj = '';
  String cep = '';
  String bairro = '';
  String numero = '';
  String municipio = '';
  String logradouro = '';
  String razaoSocial = '';

  CnpjModel();

  CnpjModel.fromJson(Map<String, dynamic> json) {
    cnpj = json['cnpj'];
    cep = json['cep'];
    bairro = json['bairro'];
    numero = json['numero'];
    municipio = json['municipio'];
    logradouro = json['logradouro'];
    razaoSocial = json['razao_social'];
  }
}
