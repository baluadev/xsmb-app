import 'package:xsmb_app/core/network/core.dart';
import 'package:xsmb_app/core/network/network.dart';
import 'package:xsmb_app/core/utils/dependency_injection.dart';
import 'package:xsmb_app/entities/result_enti.dart';

class XsmbRepo {
  Future<List<ResultEnti>> getAll() async {
    try {
      final data = await di<Network>().get(
        RequestParams(
          domain: 'xoso188.net',
          path: '/api/front/open/lottery/history/low/all/game',
          params: {'page': 1, 'pageSize': 1200, 'gameCode': 'miba'},
        ),
      );

      final List rows = data['rows'];
      final List<ResultEnti> list = [];
      for (var e in rows) {
        list.add(ResultEnti.fromJson(e));
      }
      return list;
    } catch (e) {
      return [];
    }
  }

  Future getLastesDate() async {}
}
