import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_fonts/google_fonts.dart';
import 'second_page.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized(); // ⬅️ penting untuk async
  await Firebase.initializeApp(); // ⬅️ inisialisasi Firebase
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      textTheme: GoogleFonts.poppinsTextTheme(),
      brightness: Brightness.light,
      primaryColor: Colors.blue,
      colorScheme: ColorScheme.fromSwatch().copyWith(secondary: Colors.cyan),
    ),
    home: MyApp(),
  ));
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  MyAppState createState() => MyAppState();
}

class MyAppState extends State<MyApp> {

  String? studentName;
  int? studentNim;         // Ubah ke int
  String? studentAlamat;
  int? studentSemester;    // Ubah ke int

  void getStudentName(String value) {
    setState(() {
      studentName = value;
    });
  }

  void getStudentNim(String value) {
    setState(() {
      studentNim = int.tryParse(value); // parsing ke int
    });
  }

  void getStudentAlamat(String value) {
    setState(() {
      studentAlamat = value;
    });
  }

  void getStudentSemester(String value) {
    setState(() {
      studentSemester = int.tryParse(value); // parsing ke int
    });
  }

  void showSnackBar(BuildContext context, String message, {Color color = Colors.green}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: TextStyle(color: Colors.white)),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: Duration(seconds: 2),
      ),
    );
  }


  final TextEditingController nameController = TextEditingController();
  final TextEditingController nimController = TextEditingController();
  final TextEditingController alamatController = TextEditingController();
  final TextEditingController semesterController = TextEditingController();

  Future<void> createData(BuildContext context) async {
    print("Create data dipanggil");
    try {
      DocumentReference documentReference = FirebaseFirestore.instance
          .collection("MyStudents")
          .doc(studentName);

      Map<String, dynamic> students = {
        "student_name": studentName,
        "student_nim": studentNim,
        "student_alamat": studentAlamat,
        "student_semester": studentSemester,
      };

      await documentReference.set(students);
      print("$studentName created ✅");
      showSnackBar(context, "Data berhasil ditambahkan ✅");
    } catch (e) {
      print("🔥 Error saat create data: $e");
      showSnackBar(context, "Gagal menambah data ❌", color: Colors.red);
    }
  }


  void readData(BuildContext context) {
    FirebaseFirestore.instance
        .collection("MyStudents")
        .doc(nameController.text)
        .get()
        .then((datasnapshot) {
      if (datasnapshot.exists) {
        var data = datasnapshot.data() as Map<String, dynamic>;
        setState(() {
          nameController.text = data["student_name"].toString();
          nimController.text = data["student_nim"].toString();
          alamatController.text = data["student_alamat"].toString();
          semesterController.text = data["student_semester"].toString();
        });
        showSnackBar(context, "Data ditemukan 📖");
      } else {
        print("Document tidak ditemukan!");
        showSnackBar(context, "Data tidak ditemukan ❌", color: Colors.red);
      }
    }).catchError((e) {
      print("🔥 Error saat read data: $e");
      showSnackBar(context, "Gagal membaca data ❌", color: Colors.red);
    });
  }


  Future<void> updateData(BuildContext context) async {
    print("Update data dipanggil");
    try {
      DocumentReference documentReference = FirebaseFirestore.instance
          .collection("MyStudents")
          .doc(nameController.text);

      Map<String, dynamic> students = {
        "student_name": nameController.text,
        "student_nim": nimController.text,
        "student_alamat": alamatController.text,
        "student_semester": semesterController.text,
      };

      await documentReference.update(students);
      print("${nameController.text} updated ✅");
      showSnackBar(context, "Data berhasil diupdate 🔄");
    } catch (e) {
      print("🔥 Error saat update data: $e");
      showSnackBar(context, "Gagal update data ❌", color: Colors.red);
    }
  }


  Future<void> deleteData(BuildContext context) async {
    print("Delete data dipanggil");
    try {
      DocumentReference documentReference = FirebaseFirestore.instance
          .collection("MyStudents")
          .doc(studentName);

      await documentReference.delete();
      print("$studentName deleted 🗑️");
      showSnackBar(context, "Data berhasil dihapus 🗑️");
    } catch (e) {
      print("🔥 Error saat delete data: $e");
      showSnackBar(context, "Gagal menghapus data ❌", color: Colors.red);
    }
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
              controller: nameController,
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
              controller: nimController,
              decoration: InputDecoration(
                labelText: 'NIM',
                hintText: 'Masukkan NIM Anda',
                fillColor: Colors.white,
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: const Color.fromARGB(255, 122, 122, 122), width: 0.6),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue, width: 2.0),
                ),
              ),
              keyboardType: TextInputType.number, // hanya angka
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
              controller: alamatController,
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
              controller: semesterController,
              decoration: InputDecoration(
                labelText: 'Semester',
                hintText: 'Masukkan Semester Anda',
                fillColor: Colors.white,
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: const Color.fromARGB(255, 122, 122, 122), width: 0.6),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue, width: 2.0),
                ),
              ),
              keyboardType: TextInputType.number, // hanya angka
              onChanged: (String semester) {
                getStudentSemester(semester);
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                child: Text("Create", style: TextStyle(color: Colors.white)),
                onPressed: () {
                  createData(context); // ✅ kirim context
                },
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                child: Text("Read", style: TextStyle(color: Colors.white)),
                onPressed: () {
                  readData(context); // ✅ kirim context
                },
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                child: Text("Update", style: TextStyle(color: Colors.white)),
                onPressed: () {
                  updateData(context); // ✅ kirim context
                },
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                child: Text("Delete", style: TextStyle(color: Colors.white)),
                onPressed: () {
                  deleteData(context); // ✅ kirim context
                },
              ),
            ],
          ),
          
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance.collection("MyStudents").snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return Center(
                    child: Text(
                      "Belum ada data 🚀",
                      style: GoogleFonts.poppins(fontSize: 16),
                    ),
                  );
                }

                var docs = snapshot.data!.docs;
                final rowColors = [
                  Colors.red.shade50,
                  Colors.green.shade50,
                  Colors.blue.shade50,
                  Colors.yellow.shade50,
                ];

                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    headingRowColor: MaterialStateColor.resolveWith(
                        (states) => Colors.blue.shade100),
                    border: TableBorder.all(color: Colors.grey.shade300),
                    dataRowHeight: 60,
                    headingRowHeight: 45,
                    columnSpacing: 20,
                    columns: const [
                      DataColumn(label: Text("Nama")),
                      DataColumn(label: Text("NIM")),
                      DataColumn(label: Text("Alamat")),
                      DataColumn(label: Text("Semester")),
                    ],
                    rows: List<DataRow>.generate(
                      docs.length,
                      (index) {
                        var doc = docs[index].data() as Map<String, dynamic>;
                        return DataRow.byIndex(
                          index: index,
                          color: MaterialStateProperty.all(
                            rowColors[index % rowColors.length],
                          ),
                          cells: [
                            DataCell(
                              GestureDetector(
                                onTap: () {
                                  var doc = docs[index].data() as Map<String, dynamic>;
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => SecondPage(studentData: doc),
                                    ),
                                  );
                                },
                                child: Text(
                                  doc["student_name"]?.toString() ?? "",
                                  style: GoogleFonts.poppins(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue,
                                  ),
                                ),
                              ),
                            ),
                            DataCell(Text(
                              doc["student_nim"]?.toString() ?? "",
                              style: GoogleFonts.poppins(
                                  fontSize: 14, color: Colors.black),
                            )),
                            DataCell(Text(
                              doc["student_alamat"]?.toString() ?? "",
                              style: GoogleFonts.poppins(fontSize: 12),
                            )),
                            DataCell(Text(
                              doc["student_semester"]?.toString() ?? "",
                              style: GoogleFonts.poppins(
                                  fontSize: 16, color: Colors.black),
                            )),
                          ],
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ),

          // 🔹 Bagian tombol (di bawah tabel)
          // Padding(
          //   padding: const EdgeInsets.all(16.0),
          //   child: ElevatedButton(
          //     style: ElevatedButton.styleFrom(
          //       backgroundColor: Colors.blue,
          //       shape:
          //           RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          //     ),
          //     onPressed: () {
          //       // pindah ke halaman baru
          //       Navigator.push(
          //         context,
          //         MaterialPageRoute(builder: (context) => const SecondPage()),
          //       );
          //     },
          //     child: Text(
          //       "Pindah ke Halaman Kedua",
          //       style: GoogleFonts.poppins(color: Colors.white),
          //     ),
          //   ),
          // ),


        ]
      ),
    );
  }
}
