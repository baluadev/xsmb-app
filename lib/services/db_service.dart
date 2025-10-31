import 'package:isar/isar.dart';
import 'package:xsmb_app/data/result.dart';

class DBService {
  static final DBService _inst = DBService._internal();
  static DBService inst = DBService();
  factory DBService() {
    return _inst;
  }
  DBService._internal();
  late Isar isar;
  Future<void> openDB(String dirPath) async {
    isar = await Isar.open([ResultSchema], directory: dirPath);
  }
}
