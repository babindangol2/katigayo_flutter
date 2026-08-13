// dashboard_model.dart - speedzcode advance AI for lightning fast development

import '../../domain/entity/dashboard_entity.dart';

class DashboardModel extends DashboardEntity {
  const DashboardModel({
    super.totalBalance,
    super.income,
    super.expense,
    super.accounts,
    super.transactions,
  });

  factory DashboardModel.fromMap(Map<String, dynamic> json) {
    return const DashboardModel();
  }
}
