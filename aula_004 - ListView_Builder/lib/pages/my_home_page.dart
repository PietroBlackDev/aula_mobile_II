import 'package:aula_004/models/UserModel.dart';
import 'package:aula_004/shared/loading.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<UserModel> listaPosts = [];

  void consultaPosts() async {
    try {
      Loading.show(context, mensagem: 'consultando Dados ...');
      listaPosts.clear();
      String url = 'https://dummyjson.com/users';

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
        listaPosts =
            (data['users'] as List)
                .map((post) => UserModel.fromJson(post))
                .toList();
        setState(() {});
      }
      Loading.hide();
    } catch (e) {
      print(e);
      Loading.hide();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo[50],
      body: RefreshIndicator(
        onRefresh: () async => consultaPosts(),
        child: Center(
          child: ListView.builder(
            itemCount: listaPosts.length,
            itemBuilder: (context, index) {
              var icone = Icons.female;
              var cor = Colors.pink;
              if (listaPosts[index].gender == "male") {
                icone = Icons.male;
                cor = Colors.blue;
              }
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  leading: CircleAvatar(
                    child: Image.network(listaPosts[index].image),
                  ),
                  tileColor: Colors.white,
                  title: Text(
                    "${listaPosts[index].id} - ${listaPosts[index].firstName}",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  subtitle: Text(listaPosts[index].lastName),
                  trailing: Icon(icone, color: cor),
                ),
              );
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: consultaPosts,
        child: Icon(Icons.refresh),
      ),
    );
  }
}
