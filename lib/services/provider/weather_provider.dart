// import 'package:flutter/material.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';

// class WeatherDataProvider extends ChangeNotifier {
//   Future getWeather() async {
//     const key = "578758fbd911dc8d69bb1ad87f52f018";
//     bool serviceEnabled;
//     LocationPermission permission;

//     serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       return Future.error('Konum hizmetleri devre dışı. Lütfen konum hizmetlerini etkinleştirin.');
//     }

//     permission = await Geolocator.requestPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         return Future.error('Konum izinleri reddedildi.');
//       }
//     }

//     if (permission == LocationPermission.deniedForever) {
//       return Future.error('Konum izinleri kalıcı olarak reddedildi, izin isteyemiyoruz.');
//     }

//     Position position = await Geolocator.getCurrentPosition(
//       desiredAccuracy: LocationAccuracy.high,
//     );

//     double convertToFahrenheit(double fahrenheit) {
//       return (fahrenheit - 32) * 5 / 9;
//     }

//     http.Response response = await http.get(Uri.parse(
//         'http://api.openweathermap.org/data/2.5/weather?lat=${position.latitude}&lon=${position.longitude}&units=imperial&appid=${key}&lang=tr'));

//     var results = jsonDecode(response.body);
//     if (_isMounted) {
//       setState(() {
//         context.read<WeatherData>().temp = convertToFahrenheit(results['main']['temp']);
//         context.read<WeatherData>().description = results['weather'][0]['description'];
//         context.read<WeatherData>().icon = results['weather'][0]['icon'];
//         context.read<WeatherData>().currently = results['weather'][0]['main'];
//         context.read<WeatherData>().humidity = results['main']['humidity'];
//         context.read<WeatherData>().windSpeed = results['wind']['speed'];
//         context.read<WeatherData>().city = results['name'];
//         context.read<WeatherData>().country = results['sys']['country'];
//       });
//     }
//   }
// }








// import 'dart:io';
// import 'dart:async';
// import 'dart:convert'; // Base64 için

// import 'package:flutter/material.dart';
// import 'package:flutter_application_1/db_helper/mongodb.dart'; // MongoDB bağlantı sınıfı
// import 'package:flutter_application_1/global/global.dart';
// import 'package:flutter_application_1/widgets/error_dialog.dart';
// import 'package:flutter_application_1/widgets/progress_bar%20copy.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:flutter_image_compress/flutter_image_compress.dart';
// import 'package:mongo_dart/mongo_dart.dart' as mongo_dart; // Önekle import

// class KategoriEkleScreen extends StatefulWidget {
//   const KategoriEkleScreen({super.key});

//   @override
//   State<KategoriEkleScreen> createState() => _KategoriEkleScreenState();
// }

// class _KategoriEkleScreenState extends State<KategoriEkleScreen> {
//   XFile? imageXFile;
//   final ImagePicker _picker = ImagePicker();
//   TextEditingController titleController = TextEditingController();
//   bool uploading = false;
//   String uniqueIdName = DateTime.now().millisecondsSinceEpoch.toString();
//   List<String> selectedClothes = [];
//   List<Map<String, dynamic>> categories = []; // Kategorileri saklamak için liste

//   @override
//   void initState() {
//     super.initState();
//     // MongoDB bağlantısını başlat
//     MongoDatabase.instance.connect().then((_) {
//       debugPrint("MongoDB bağlantısı başarılı bir şekilde başlatıldı.");
//       // Kategorileri çek
//       fetchCategories();
//     }).catchError((e) {
//       debugPrint("MongoDB bağlantı hatası: $e");
//       if (mounted) {
//         showDialog(
//           context: context,
//           builder: (c) {
//             return ErrorDialog(
//               message: "MongoDB bağlantı hatası: $e\nLütfen internet bağlantınızı kontrol edin veya MongoDB Atlas yapılandırmasını doğrulayın.",
//             );
//           },
//         );
//       }
//     });
//   }

//   @override
//   void dispose() {
//     // MongoDB bağlantısını kapat
//     MongoDatabase.instance.close();
//     titleController.dispose();
//     super.dispose();
//   }

//   // MongoDB'den kategorileri çekme fonksiyonu
//   Future<void> fetchCategories() async {
//     try {
//       final userUID = sharedPreferences?.getString("uid");
//       if (userUID == null) {
//         debugPrint("User UID bulunamadı.");
//         if (mounted) {
//           showDialog(
//             context: context,
//             builder: (c) {
//               return ErrorDialog(
//                 message: "Kullanıcı kimliği bulunamadı. Lütfen giriş yapın.",
//               );
//             },
//           );
//         }
//         return;
//       }
//       debugPrint("Kategoriler çekiliyor... UserUID: $userUID");
//       final collection = MongoDatabase.instance.getCollection();
//       debugPrint("Koleksiyon alındı: categories");
//       final fetchedCategories = await collection.find(mongo_dart.where.eq("userUID", userUID)).toList();
//       debugPrint("Kategoriler alındı: ${fetchedCategories.length} kategori bulundu.");
//       setState(() {
//         categories = fetchedCategories.cast<Map<String, dynamic>>();
//       });
//       debugPrint("Kategoriler başarıyla çekildi ve state güncellendi: ${categories.length} kategori.");
//     } catch (e) {
//       debugPrint("Kategoriler çekilirken hata oluştu: $e");
//       if (mounted) {
//         showDialog(
//           context: context,
//           builder: (c) {
//             return ErrorDialog(
//               message: "Kategoriler çekilirken hata oluştu: $e\nLütfen internet bağlantınızı kontrol edin.",
//             );
//           },
//         );
//       }
//     }
//   }

//   Widget giyimButton(String metin, IconData icon, VoidCallback onPressed) {
//     Widget iconWidget = Icon(icon);
//     if (metin == 'Üst Giyim') {
//       iconWidget = Image.asset(
//         'assets/images/ustgiyim.png',
//         width: 24,
//         height: 24,
//       );
//     }
//     if (metin == 'Alt Giyim') {
//       iconWidget = Image.asset(
//         'assets/images/altgiyim.png',
//         width: 24,
//         height: 24,
//       );
//     }
//     if (metin == 'Dış Giyim') {
//       iconWidget = Image.asset(
//         'assets/images/disgiyim.png',
//         width: 24,
//         height: 24,
//       );
//     }
//     if (metin == 'Ayakkabı') {
//       iconWidget = Image.asset(
//         'assets/images/ayakkabi.png',
//         width: 24,
//         height: 24,
//       );
//     }
//     if (metin == 'Aksesuar') {
//       iconWidget = Image.asset(
//         'assets/images/aksesuar.png',
//         width: 24,
//         height: 24,
//       );
//     }
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 8.0),
//       child: Column(
//         children: [
//           ElevatedButton(
//             onPressed: () {
//               setState(() {
//                 if (selectedClothes.contains(metin)) {
//                   selectedClothes.clear();
//                 } else {
//                   selectedClothes = [metin];
//                 }
//               });
//               onPressed();
//             },
//             style: ElevatedButton.styleFrom(
//               shape: const CircleBorder(),
//               padding: const EdgeInsets.all(10),
//               backgroundColor: selectedClothes.contains(metin) ? Colors.blue : Colors.transparent,
//               foregroundColor: Colors.black,
//             ),
//             child: iconWidget,
//           ),
//           const SizedBox(height: 3),
//           Text(metin),
//         ],
//       ),
//     );
//   }

//   Widget defaultScreen() {
//     return Scaffold(
//       appBar: AppBar(
//         flexibleSpace: Container(
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               colors: [
//                 Color.fromARGB(255, 207, 70, 241),
//                 Color.fromARGB(255, 72, 70, 228),
//               ],
//               begin: FractionalOffset(0.0, 0.0),
//               end: FractionalOffset(1.0, 0.0),
//               stops: [0.0, 1.0],
//               tileMode: TileMode.clamp,
//             ),
//           ),
//         ),
//         title: const Text(
//           "Yeni Kategori Ekle",
//           style: TextStyle(fontSize: 30, fontFamily: "Lobster", color: Color.fromARGB(240, 239, 231, 231)),
//         ),
//         centerTitle: true,
//         automaticallyImplyLeading: false,
//         leading: IconButton(
//           icon: const Icon(
//             Icons.arrow_back,
//             color: Colors.white,
//           ),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(
//               Icons.shop_two,
//               color: Colors.grey,
//               size: 200.0,
//             ),
//             InkWell(
//               onTap: () {
//                 takeImage(context);
//               },
//               child: Container(
//                 decoration: BoxDecoration(
//                   gradient: const LinearGradient(
//                     colors: [
//                       Color.fromARGB(255, 207, 70, 241),
//                       Color.fromARGB(255, 72, 70, 228),
//                     ],
//                     begin: FractionalOffset(0.0, 0.0),
//                     end: FractionalOffset(1.0, 0.0),
//                     stops: [0.0, 1.0],
//                     tileMode: TileMode.clamp,
//                   ),
//                   borderRadius: BorderRadius.circular(10.0),
//                 ),
//                 width: MediaQuery.of(context).size.width - 200,
//                 height: 45,
//                 child: const Center(
//                   child: Text(
//                     "Ekle",
//                     style: TextStyle(color: Colors.white, fontSize: 18, fontFamily: "Lobster"),
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 20),
//             // Daha önce yüklenmiş kategorileri listele
//             Expanded(
//               child: ListView.builder(
//                 itemCount: categories.length,
//                 itemBuilder: (context, index) {
//                   final category = categories[index];
//                   final imageBase64 = category['imageBase64'] as String?;
//                   return ListTile(
//                     leading: imageBase64 != null
//                         ? Image.memory(
//                             base64Decode(imageBase64),
//                             width: 50,
//                             height: 50,
//                             fit: BoxFit.cover,
//                             errorBuilder: (context, error, stackTrace) => const Icon(
//                               Icons.broken_image,
//                               color: Colors.grey,
//                             ),
//                           )
//                         : const Icon(
//                             Icons.image_not_supported,
//                             color: Colors.grey,
//                           ),
//                     title: Text(category['categoryTitle'] ?? 'Başlık Yok'),
//                     subtitle: Text(category['clothes'] ?? 'Giyim Türü Yok'),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Future<void> takeImage(BuildContext mContext) {
//     return showDialog(
//       context: mContext,
//       builder: (context) {
//         return SimpleDialog(
//           title: const Text(
//             "Kategori Resmi",
//             style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontFamily: "Lobster"),
//           ),
//           children: [
//             SimpleDialogOption(
//               onPressed: captureImageWithCamera,
//               child: const Text(
//                 "Fotoğraf Çek",
//                 style: TextStyle(fontSize: 18, color: Colors.grey, fontFamily: "Lobster"),
//               ),
//             ),
//             SimpleDialogOption(
//               onPressed: pickImageFromGallery,
//               child: const Text(
//                 "Galeriden Seç",
//                 style: TextStyle(fontSize: 18, color: Colors.grey, fontFamily: "Lobster"),
//               ),
//             ),
//             SimpleDialogOption(
//               onPressed: () => Navigator.pop(context),
//               child: const Text(
//                 "Vazgeç",
//                 style: TextStyle(fontSize: 18, color: Colors.red, fontFamily: "Lobster"),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   Future<void> captureImageWithCamera() async {
//     Navigator.pop(context);

//     try {
//       imageXFile = await _picker.pickImage(
//         source: ImageSource.camera,
//         maxHeight: 720,
//         maxWidth: 1280,
//       );
//       debugPrint("Kameradan resim seçildi: ${imageXFile?.path}");
//     } catch (e) {
//       debugPrint("Kameradan resim seçilirken hata: $e");
//       if (mounted) {
//         showDialog(
//           context: context,
//           builder: (c) {
//             return ErrorDialog(
//               message: "Kameradan resim seçilirken hata: $e",
//             );
//           },
//         );
//       }
//     }

//     setState(() {});
//   }

//   Future<void> pickImageFromGallery() async {
//     Navigator.pop(context);

//     try {
//       imageXFile = await _picker.pickImage(
//         source: ImageSource.gallery,
//         maxHeight: 720,
//         maxWidth: 1280,
//       );
//       debugPrint("Galeriden resim seçildi: ${imageXFile?.path}");
//     } catch (e) {
//       debugPrint("Galeriden resim seçilirken hata: $e");
//       if (mounted) {
//         showDialog(
//           context: context,
//           builder: (c) {
//             return ErrorDialog(
//               message: "Galeriden resim seçilirken hata: $e",
//             );
//           },
//         );
//       }
//     }

//     setState(() {});
//   }

//   Widget menusUploadFormScreen() {
//     return Scaffold(
//       appBar: AppBar(
//         flexibleSpace: Container(
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               colors: [
//                 Color.fromARGB(255, 207, 70, 241),
//                 Color.fromARGB(255, 72, 70, 228),
//               ],
//               begin: FractionalOffset(0.0, 0.0),
//               end: FractionalOffset(1.0, 0.0),
//               stops: [0.0, 1.0],
//               tileMode: TileMode.clamp,
//             ),
//           ),
//         ),
//         title: const Text(
//           "Kategori Ekleniyor",
//           style: TextStyle(fontSize: 20, fontFamily: "Lobster", color: Colors.white),
//         ),
//         centerTitle: true,
//         automaticallyImplyLeading: true,
//         leading: IconButton(
//           icon: const Icon(
//             Icons.arrow_back,
//             color: Colors.white,
//           ),
//           onPressed: () {
//             clearMenuUploadForm();
//           },
//         ),
//         actions: [
//           TextButton(
//             onPressed: uploading ? null : () => validateUploadForm(),
//             child: const Text(
//               "Ekle",
//               style: TextStyle(
//                 color: Colors.white,
//                 fontWeight: FontWeight.bold,
//                 fontSize: 18,
//                 fontFamily: "Lobster",
//                 letterSpacing: 2,
//               ),
//             ),
//           ),
//         ],
//       ),
//       body: ListView(
//         children: [
//           uploading == true ? linearProgress() : const Text(""),
//           SizedBox(
//             height: 230,
//             width: MediaQuery.of(context).size.width * 0.8,
//             child: Center(
//               child: Container(
//                 decoration: BoxDecoration(
//                   image: DecorationImage(
//                     image: FileImage(File(imageXFile!.path)),
//                     fit: BoxFit.contain,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           const Divider(
//             color: Colors.grey,
//             thickness: 1,
//           ),
//           ListTile(
//             leading: const Icon(
//               Icons.category,
//               color: Color(0xFFFFBED7),
//             ),
//             title: Container(
//               width: 250,
//               child: TextField(
//                 style: const TextStyle(fontSize: 18, color: Colors.black),
//                 controller: titleController,
//                 decoration: const InputDecoration(
//                   hintText: "Kategori Adı",
//                   hintStyle: TextStyle(color: Colors.black54, fontFamily: "Lobster"),
//                   border: InputBorder.none,
//                 ),
//               ),
//             ),
//           ),
//           const Divider(
//             color: Colors.grey,
//             thickness: 1,
//           ),
//           ListTile(
//             leading: const Icon(
//               Icons.shopping_bag,
//               color: Color(0xFFFFBED7),
//             ),
//             title: SingleChildScrollView(
//               scrollDirection: Axis.horizontal,
//               child: Row(
//                 children: [
//                   giyimButton('Üst Giyim', Icons.image, () {}),
//                   giyimButton('Alt Giyim', Icons.image, () {}),
//                   giyimButton('Dış Giyim', Icons.image, () {}),
//                   giyimButton('Ayakkabı', Icons.image, () {}),
//                   giyimButton('Aksesuar', Icons.image, () {}),
//                 ],
//               ),
//             ),
//           ),
//           const Divider(
//             color: Colors.grey,
//             thickness: 1,
//           ),
//         ],
//       ),
//     );
//   }

//   void clearMenuUploadForm() {
//     setState(() {
//       titleController.clear();
//       imageXFile = null;
//     });
//   }

//   Future<void> validateUploadForm() async {
//     if (titleController.text.isEmpty || selectedClothes.isEmpty) {
//       String errorMessage = "Lütfen ";

//       if (titleController.text.isEmpty) {
//         errorMessage += "kategori adını doldurun";
//       } else if (selectedClothes.isEmpty) {
//         errorMessage += " bir giyim türü seçin";
//       }

//       if (mounted) {
//         showDialog(
//           context: context,
//           builder: (c) {
//             return ErrorDialog(
//               message: errorMessage,
//             );
//           },
//         );
//       }
//     } else {
//       setState(() {
//         uploading = true;
//       });

//       String? imageBase64 = await convertImageToBase64(File(imageXFile!.path));

//       if (imageBase64 == null) {
//         debugPrint("Resim Base64'e çevrilemedi.");
//         if (mounted) {
//           setState(() {
//             uploading = false;
//           });
//           showDialog(
//             context: context,
//             builder: (c) {
//               return ErrorDialog(
//                 message: "Resim dönüştürme hatası. Lütfen tekrar deneyin.",
//               );
//             },
//           );
//         }
//         return;
//       }

//       debugPrint("Resim başarıyla Base64'e çevrildi. Base64 uzunluğu: ${imageBase64.length}");

//       String selectedClothesString = selectedClothes.join('');
//       await saveInfo(imageBase64, selectedClothesString);
//     }
//   }

//   Future<void> saveInfo(String imageBase64, String clothes) async {
//     final userUID = sharedPreferences?.getString("uid");
//     if (sharedPreferences == null || uniqueIdName == null) {
//       debugPrint("Kullanıcı kimliği veya uniqueIdName eksik.");
//       if (mounted) {
//         setState(() {
//           uploading = false;
//         });
//         showDialog(
//           context: context,
//           builder: (c) {
//             return ErrorDialog(
//               message: "Kullanıcı kimliği bulunamadı.",
//             );
//           },
//         );
//       }
//       return;
//     }

//     debugPrint("Veri kaydediliyor... UserUID: $userUID, CategoryID: $uniqueIdName");
//     debugPrint("Gönderilecek veri: categoryID: $uniqueIdName, userUID: $userUID, categoryTitle: ${titleController.text}, clothes: $clothes");

//     // MongoDB'ye veri ekleme
//     final collection = MongoDatabase.instance.getCollection();

//     try {
//       // Koleksiyonun var olduğundan emin olalım
//       debugPrint("Koleksiyon alındı: categories");
//       final collectionNames = await MongoDatabase.instance.getCollection().db.getCollectionNames();
//       debugPrint("Mevcut koleksiyonlar: $collectionNames");
//       if (!collectionNames.contains('categories')) {
//         debugPrint("Categories koleksiyonu bulunamadı, oluşturuluyor...");
//         await MongoDatabase.instance.getCollection().db.createCollection('categories');
//         debugPrint("Categories koleksiyonu oluşturuldu.");
//       }

//       debugPrint("Veri MongoDB'ye kaydediliyor...");
//       await collection.insertOne({
//         "categoryID": uniqueIdName,
//         "userUID": userUID,
//         "categoryTitle": titleController.text.toString(),
//         "clothes": clothes,
//         "publishedDate": DateTime.now().toIso8601String(),
//         "status": "available",
//         "imageBase64": imageBase64, // Resmi Base64 olarak saklıyoruz
//       });
//       debugPrint("Veri başarıyla MongoDB'ye kaydedildi.");
//       clearMenuUploadForm();

//       // Kategorileri yeniden çek
//       await fetchCategories();

//       if (mounted) {
//         Navigator.pop(context);
//       }

//       setState(() {
//         uniqueIdName = DateTime.now().millisecondsSinceEpoch.toString();
//         uploading = false;
//       });
//     } catch (e) {
//       debugPrint("Veri kaydedilirken hata oluştu: $e");
//       debugPrint("Hata türü: ${e.runtimeType}");
//       if (e is mongo_dart.MongoDartError) {
//         debugPrint("MongoDB hata detayları: ${e.message}");
//       }
//       if (mounted) {
//         setState(() {
//           uploading = false;
//         });
//         showDialog(
//           context: context,
//           builder: (c) {
//             return ErrorDialog(
//               message: "Veri kaydedilirken hata oluştu: $e\nLütfen internet bağlantınızı kontrol edin veya MongoDB Atlas yapılandırmasını doğrulayın.",
//             );
//           },
//         );
//       }
//     }
//   }

//   Future<String?> convertImageToBase64(File imageFile) async {
//     try {
//       debugPrint("Resim sıkıştırma başlıyor: ${imageFile.path}");
//       // Resmi sıkıştır
//       final compressedImage = await FlutterImageCompress.compressAndGetFile(
//         imageFile.path,
//         '${imageFile.path}_compressed.jpg',
//         quality: 50,
//         minWidth: 720,
//         minHeight: 720,
//       );

//       if (compressedImage == null) {
//         debugPrint('Image compression failed');
//         return null;
//       }

//       debugPrint("Resim başarıyla sıkıştırıldı: ${compressedImage.path}");

//       // Sıkıştırılmış resmin boyutunu kontrol et
//       final compressedSize = await compressedImage.length();
//       debugPrint("Sıkıştırılmış resim boyutu: ${compressedSize / 1024} KB");

//       // Resmi Base64'e çevir
//       final bytes = await compressedImage.readAsBytes();
//       final base64String = base64Encode(bytes);
//       debugPrint("Resim Base64'e çevrildi. Base64 uzunluğu: ${base64String.length}");
//       return base64String;
//     } catch (e) {
//       debugPrint('Error converting image to Base64: $e');
//       return null;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return imageXFile == null ? defaultScreen() : menusUploadFormScreen();
//   }
// }