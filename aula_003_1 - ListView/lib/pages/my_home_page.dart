import 'package:aula_003_1/pages/pagina2.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo[50],
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: ListView(
            children: [
              ListTile(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Pagina2()),
                  );
                },
                leading: CircleAvatar(
                  child: Icon(Icons.check),
                  backgroundColor: Colors.green,
                ),
                title: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Pietro',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '325983153423',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),

                subtitle: Text(
                  'BLACKPIETRO2@GMAIL.COM',
                  style: TextStyle(color: Colors.grey),
                ),
                trailing: Icon(Icons.arrow_forward_ios_outlined),
              ),
              Divider(),
              ListTile(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Pagina2()),
                  );
                },
                leading: CircleAvatar(
                  child: Icon(Icons.cancel_sharp),
                  backgroundColor: Colors.red,
                ),
                title: Text(
                  '21409532404',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  'HOTELEIRA LEGAL VILLA',
                  style: TextStyle(color: Colors.grey),
                ),
                trailing: Icon(Icons.cancel_outlined),
              ),
              Divider(),
              ListTile(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Pagina2()),
                  );
                },
                leading: CircleAvatar(
                  child: Icon(Icons.check),
                  backgroundColor: Colors.green,
                ),
                title: Text(
                  'Uma descricao legal em',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('145,30', style: TextStyle(color: Colors.grey)),
                trailing: Icon(Icons.edit),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
