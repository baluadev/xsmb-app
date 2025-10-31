import 'package:isar/isar.dart';

part 'result.g.dart';

@Collection()
class Result {
  Id id = Isar.autoIncrement;
  DateTime? date;
  String? specNum;
  List<String>? otherNums;
  DateTime? createdAt;
  DateTime? updatedAt;
}
