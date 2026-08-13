// dashboard_rpl.dart - speedzcode advance AI for lightning fast development

import 'package:dartz/dartz.dart';

import '../../../../core/utils/typedef.dart';
import '../../../common/domain/entity/app_entity.dart';
import '../../domain/entity/dashboard_entity.dart';
import '../../domain/entity/dashboard_param.dart';
import '../../domain/repository/dashboard_rp.dart';
import '../source/dashboard_ds.dart';

class DashboardRpl implements DashboardRp {
  final DashboardDs _dataSource;

  DashboardRpl(this._dataSource);

  @override
  ResultFuture<DashboardEntity> getDashboardData(DashboardParam param) async {
    try {
      final res = await _dataSource.getDashboardData(param);
      return Right(AppEntity(data: res, message: 'Success'));
    } catch (e) {
      return Left(e.toString());
    }
  }
}
