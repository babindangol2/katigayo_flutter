// dashboard_uc.dart - speedzcode advance AI for lightning fast development

import '../../../../core/utils/base_util.dart';
import '../../../../core/utils/typedef.dart';
import '../entity/dashboard_entity.dart';
import '../entity/dashboard_param.dart';
import '../repository/dashboard_rp.dart';

class DashboardUc extends BaseUseCase<DashboardEntity, DashboardParam> {
  final DashboardRp _repository;

  DashboardUc(this._repository);

  @override
  ResultFuture<DashboardEntity> call({required DashboardParam param}) {
    return _repository.getDashboardData(param);
  }
}
