import 'dart:convert';

class ResultEnti {
  String? turnNum;
  String? openNum;
  List<String>? others;

  ResultEnti({
    required this.turnNum,
    required this.openNum,
    required this.others,
  });

  factory ResultEnti.fromJson(Map<String, dynamic> json) {
    String openNum = (json['openNum'] ?? '') as String;
    if (openNum.isNotEmpty) {
      openNum = openNum.replaceAll(',', '');
      openNum = openNum
          .padLeft(2, '0')
          .substring(openNum.length > 2 ? openNum.length - 2 : 0);
    }

    final rawDetail = json['detail'];
    final List<dynamic> parsed = jsonDecode(rawDetail);

    final List<String> others = [];
    for (int i = 0; i < parsed.length; i++) {
      final e = parsed[i];
      final nums = e
          .toString()
          .split(',')
          .map((numStr) => numStr.trim())
          .where((numStr) => numStr.isNotEmpty)
          .map((numStr) {
            if (numStr.length >= 2) return numStr.substring(numStr.length - 2);
            return numStr.padLeft(2, '0');
          })
          .toList();
      others.addAll(nums);
    }

    return ResultEnti(
      turnNum: json['turnNum'] ?? '',
      openNum: openNum,
      others: others,
    );
  }

  Map<String, dynamic> toJson() {
    return {'turnNum': turnNum, 'openNum': openNum, 'others': others};
  }
}
