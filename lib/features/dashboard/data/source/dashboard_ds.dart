// dashboard_ds.dart - speedzcode advance AI for lightning fast development

import '../model/dashboard_model.dart';
import '../../domain/entity/dashboard_param.dart';

abstract class DashboardDs {
  Future<DashboardModel> getDashboardData(DashboardParam param);
}

class DashboardRds implements DashboardDs {
  const DashboardRds();

  @override
  Future<DashboardModel> getDashboardData(DashboardParam param) async {
    return const DashboardModel();
  }
}
