import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
  theme: ThemeData(
    brightness: Brightness.light,
    primaryColor: Colors.blue,
    colorScheme: ColorScheme.fromSwatch().copyWith(secondary: Colors.cyan),
  ),
  home: MyApp(),
));

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  MyAppState createState() => MyAppState();
}

class MyAppState extends State<MyApp> {
  
  String? name;
  String? nim;
  String? alamat;
  String? semester;

  void getStudentName(String value) {
    setState(() {
      name = value;
    });
  }

  void getStudentNim(String value) {
    setState(() {
      nim = value;
    });
  }

  void getStudentAlamat(String value) {
    setState(() {
      alamat = value;
    });
  }

  void getStudentSemester(String value) {
    setState(() {
      semester = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Belajar Flutter"),
      ),
      body:  Column(
        children: <Widget> [
          Padding(
            padding: const EdgeInsets.only(
              top: 12.0,
              bottom: 8.0,
              left: 14.0,
              right: 14.0,
            ),
            child: TextFormField(
              decoration: InputDecoration(
                labelText: 'Name',
                hintText: 'Masukkan Nama Anda',
                fillColor: Colors.white,
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: const Color.fromARGB(255, 122, 122, 122), width: 0.6),),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue, width: 2.0))),
              onChanged: (String name){
                getStudentName(name);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              top: 12.0,
              bottom: 8.0,
              left: 14.0,
              right: 14.0,
            ),
            child: TextFormField(
              decoration: InputDecoration(
                labelText: 'NIM',
                hintText: 'Masukkan NIM Anda',
                fillColor: Colors.white,
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: const Color.fromARGB(255, 122, 122, 122), width: 0.6),),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue, width: 2.0))),
              onChanged: (String nim) {
                getStudentNim(nim);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              top: 12.0,
              bottom: 8.0,
              left: 14.0,
              right: 14.0,
            ),
            child: TextFormField(
              decoration: InputDecoration(
                labelText: 'Alamat',
                hintText: 'Masukkan Alamat Anda',
                fillColor: Colors.white,
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: const Color.fromARGB(255, 122, 122, 122), width: 0.6),),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue, width: 2.0))),
              onChanged: (String alamat){
                getStudentAlamat(alamat);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              top: 12.0,
              bottom: 8.0,
              left: 14.0,
              right: 14.0,
            ),
            child: TextFormField(
              decoration: InputDecoration(
                labelText: 'Semester',
                hintText: 'Masukkan Semester Anda',
                fillColor: Colors.white,
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: const Color.fromARGB(255, 122, 122, 122), width: 0.6),),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue, width: 2.0))),
              onChanged: (String semester){
                getStudentSemester(semester);
              },
            ),
          )
        ]
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add),
      ),
    );
  }
}
