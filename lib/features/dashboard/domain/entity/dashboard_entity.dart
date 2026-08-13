// dashboard_entity.dart - speedzcode advance AI for lightning fast development

class AccountEntity {
  final String name;
  final String subtitle;
  final String balance;
  final bool isGolden;

  const AccountEntity({
    required this.name,
    required this.subtitle,
    required this.balance,
    this.isGolden = false,
  });
}

class TransactionEntity {
  final String title;
  final String subtitle;
  final String amount;
  final bool isIncome;

  const TransactionEntity({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.isIncome,
  });
}

class DashboardEntity {
  final String totalBalance;
  final String income;
  final String expense;
  final List<AccountEntity> accounts;
  final List<TransactionEntity> transactions;

  const DashboardEntity({
    this.totalBalance = 'Rs. 77,200',
    this.income = 'Rs. 52,000',
    this.expense = 'Rs. 8,500',
    this.accounts = const [],
    this.transactions = const [],
  });
}
