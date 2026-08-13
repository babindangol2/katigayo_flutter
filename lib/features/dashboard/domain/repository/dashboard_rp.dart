// dashboard_rp.dart - speedzcode advance AI for lightning fast development

import '../../../../core/utils/typedef.dart';
import '../entity/dashboard_entity.dart';
import '../entity/dashboard_param.dart';

abstract class DashboardRp {
  ResultFuture<DashboardEntity> getDashboardData(DashboardParam param);
}
