import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/global/global.dart';
import 'package:flutter_application_1/models/categories.dart';
import 'package:flutter_application_1/screen/category_add.dart';
import 'package:flutter_application_1/widgets/categories_design.dart';
import 'package:flutter_application_1/widgets/progress_bar%20copy.dart';

class KategoriScreen extends StatefulWidget {
  const KategoriScreen({Key? key}) : super(key: key);

  @override
  _KategoriScreenState createState() => _KategoriScreenState();
}

class _KategoriScreenState extends State<KategoriScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   flexibleSpace: Container(
      //     decoration: const BoxDecoration(
      //       gradient: LinearGradient(
      //         colors: [
      //           Color.fromARGB(255, 207, 70, 241),
      //           Color.fromARGB(255, 72, 70, 228),
      //         ],
      //         begin: FractionalOffset(0.0, 0.0),
      //         end: FractionalOffset(1.0, 0.0),
      //         stops: [0.0, 1.0],
      //         tileMode: TileMode.clamp,
      //       ),
      //     ),
      //   ),
      //   title: const Text(
      //     "Dolabım",
      //     style: TextStyle(
      //       fontSize: 30,
      //       fontFamily: "Lobster",
      //       color: Color.fromARGB(240, 239, 231, 231),
      //     ),
      //   ),
      //   centerTitle: true,
      //   automaticallyImplyLeading: false,
      // ),
      body: CustomScrollView(
        slivers: [
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance.collection("users").doc(sharedPreferences!.getString("uid")).collection("categories").snapshots(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return SliverToBoxAdapter(
                  child: Center(
                    child: circularProgress(),
                  ),
                );
              }
              return SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // عدد الأعمدة
                  crossAxisSpacing: 8.0, // المسافة بين الأعمدة
                  mainAxisSpacing: 8.0, // المسافة بين الصفوف
                  childAspectRatio: 1.0, // نسبة العرض إلى الارتفاع لكل عنصر
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    Categories model = Categories.fromJson(
                      snapshot.data!.docs[index].data()! as Map<String, dynamic>,
                    );
                    return InfoDesignWidget(
                      model: model,
                      context: context,
                    );
                  },
                  childCount: snapshot.data!.docs.length,
                ),
              );
            },
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => KategoriEkleScreen()),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromARGB(255, 207, 70, 241),
                  Color.fromARGB(255, 72, 70, 228),
                ],
                begin: FractionalOffset(0.0, 0.0),
                end: FractionalOffset(1.0, 0.0),
                stops: [0.0, 1.0],
                tileMode: TileMode.clamp,
              ),
              borderRadius: BorderRadius.circular(10.0),
            ),
            width: MediaQuery.of(context).size.width - 40,
            height: 45,
            child: Center(
              child: Text(
                "Kategori Ekle",
                style: TextStyle(color: Colors.white, fontSize: 18, fontFamily: "Lobster"),
              ),
            ),
          ),
        ),
      ),
    );
  }
}