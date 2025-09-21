import 'package:mongo_dart/mongo_dart.dart';

class MongoDatabase {
  static Db? _db;
  // MongoDB Atlas bağlantı dizesini buraya ekleyin
  static const String _connectionString = "mongodb+srv://dressmeuser:123456Dx@cluster0.edmddwy.mongodb.net/?retryWrites=true&w=majority&appName=Cluster0";
  static const String _collectionName = "categories";

  // Singleton instance
  static MongoDatabase? _instance;

  MongoDatabase._();

  static MongoDatabase get instance {
    _instance ??= MongoDatabase._();
    return _instance!;
  }

  // Bağlantıyı başlat
  Future<void> connect() async {
    try {
      if (_db == null) {
        _db = Db(_connectionString);
        await _db!.open();
        print("MongoDB Atlas bağlantısı başarılı.");
      }
    } catch (e) {
      print("MongoDB Atlas bağlantı hatası: $e");
      rethrow;
    }
  }

  // Koleksiyonu al
  DbCollection getCollection() {
    if (_db == null) {
      throw Exception("MongoDB bağlantısı başlatılmadı. Önce connect() metodunu çağırın.");
    }
    return _db!.collection(_collectionName);
  }

  // Bağlantıyı kapat
  Future<void> close() async {
    if (_db != null) {
      await _db!.close();
      _db = null;
      print("MongoDB Atlas bağlantısı kapatıldı.");
    }
  }
}