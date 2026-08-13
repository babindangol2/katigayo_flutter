// dashboard_state.dart - speedzcode advance AI for lightning fast development

part of 'dashboard_cubit.dart';

class DashboardState extends Equatable {
  final String totalBalance;
  final String income;
  final String expense;
  final List<AccountEntity> accounts;
  final List<TransactionEntity> transactions;

  const DashboardState({
    this.totalBalance = 'Rs. 77,200',
    this.income = 'Rs. 52,000',
    this.expense = 'Rs. 8,500',
    this.accounts = const [
      AccountEntity(
        name: 'NIC Asia',
        subtitle: 'Primary Account',
        balance: 'Rs. 45,500',
      ),
      AccountEntity(
        name: 'Nabil Bank',
        subtitle: 'Secondary Account',
        balance: 'Rs. 23,200',
      ),
      AccountEntity(
        name: 'eSewa',
        subtitle: 'Digital Wallet',
        balance: 'Rs. 5,000',
      ),
      AccountEntity(
        name: 'Cash',
        subtitle: 'Physical Cash',
        balance: 'Rs. 3,500',
        isGolden: true,
      ),
    ],
    this.transactions = const [
      TransactionEntity(
        title: 'Salary',
        subtitle: 'Monthly Paycheck',
        amount: '+50,000',
        isIncome: true,
      ),
      TransactionEntity(
        title: 'Lunch',
        subtitle: 'Food & Drinks',
        amount: '-500',
        isIncome: false,
      ),
      TransactionEntity(
        title: 'Shopping',
        subtitle: 'Clothing & Supplies',
        amount: '-2,000',
        isIncome: false,
      ),
    ],
  });

  @override
  List<Object?> get props => [
        totalBalance,
        income,
        expense,
        accounts,
        transactions,
      ];
}
