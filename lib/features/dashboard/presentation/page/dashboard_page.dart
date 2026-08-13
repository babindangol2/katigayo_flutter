import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:katigayo_flutter/core/router/app_routes.dart';

import '../../domain/entity/dashboard_arg.dart';
import '../../domain/entity/dashboard_entity.dart';
import '../cubit/dashboard_cubit.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key, required this.arg});
  final DashboardArg arg;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (_) => DashboardCubit())],
      child: DashboardView(arg: arg),
    );
  }
}

class DashboardView extends StatelessWidget {
  const DashboardView({super.key, required this.arg});
  final DashboardArg arg;

  static const Color _primaryNavy = Color(0xFF1E3A8A);
  static const Color _greenColor = Color(0xFF1E824C);
  static const Color _redColor = Color(0xFFD9534F);
  static const Color _goldenColor = Color(0xFFD97706);

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<DashboardCubit, DashboardState>(
          listener: (context, state) {},
        ),
      ],
      child: Scaffold(
        backgroundColor: const Color(0xFFF9F9F6),
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          title: const Text(
            'DASHBOARD',
            style: TextStyle(
              color: _primaryNavy,
              fontWeight: FontWeight.w800,
              fontSize: 18,
              letterSpacing: 1.2,
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.tune, color: _primaryNavy, size: 22),
              onPressed: () {},
            ),
          ],
        ),
        body: BlocBuilder<DashboardCubit, DashboardState>(
          builder: (context, state) {
            return SafeArea(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Total Balance Section
                    Center(
                      child: Column(
                        children: [
                          const Text(
                            'Total Balance',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF4A5568),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            state.totalBalance,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: _greenColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Income & Expense Cards Row
                    Row(
                      children: [
                        Expanded(
                          child: _buildSummaryCard(
                            title: 'Income',
                            amount: state.income,
                            amountColor: _greenColor,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildSummaryCard(
                            title: 'Expense',
                            amount: state.expense,
                            amountColor: _redColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Accounts Section Header
                    Row(
                      children: [
                        const Text(
                          'Accounts',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2D3748),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            // Navigate to Add Account Page
                            context.pushNamed(AppRoutes.addAccountRoute);
                          },
                          child: const Padding(
                            padding: EdgeInsets.only(left: 8.0),
                            child: Icon(
                              Icons.add_circle_outline,
                              size: 20,
                              color: Color(0xFF1E3A8A),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    // Accounts Card Container
                    // _buildCardContainer(
                    //   children: state.accounts.asMap().entries.map((entry) {
                    //     final index = entry.key;
                    //     final account = entry.value;
                    //     final isLast = index == state.accounts.length - 1;
                    //     return Column(
                    //       children: [
                    //         _buildAccountTile(account),
                    //         if (!isLast)
                    //           Divider(
                    //             height: 1,
                    //             thickness: 1,
                    //             color: Colors.grey.shade200,
                    //             indent: 56,
                    //           ),
                    //       ],
                    //     );
                    //   }).toList(),
                    // ),
                    // const SizedBox(height: 20),

                    // Recent Transactions Section Header
                    const Text(
                      'Recent Transactions',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: _primaryNavy,
                      ),
                    ),
                    const SizedBox(height: 8),

                    // // Recent Transactions Card Container
                    // _buildCardContainer(
                    //   children: state.transactions.asMap().entries.map((entry) {
                    //     final index = entry.key;
                    //     final tx = entry.value;
                    //     final isLast = index == state.transactions.length - 1;
                    //     return Column(
                    //       children: [
                    //         _buildTransactionTile(tx),
                    //         if (!isLast)
                    //           Divider(
                    //             height: 1,
                    //             thickness: 1,
                    //             color: Colors.grey.shade200,
                    //             indent: 56,
                    //           ),
                    //       ],
                    //     );
                    //   }).toList(),
                    // ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSummaryCard({
    required String title,
    required String amount,
    required Color amountColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300, width: 1),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF4A5568),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            amount,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: amountColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardContainer({required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade300, width: 1),
      ),
      child: Column(children: children),
    );
  }

  // Widget _buildAccountTile(AccountEntity account) {
  //   IconData iconData;
  //   Color iconBgColor;
  //   Color iconColor;

  //   if (account.name.contains('eSewa')) {
  //     iconData = Icons.account_balance_wallet;
  //     iconBgColor = const Color(0xFFFFF8E1);
  //     iconColor = _goldenColor;
  //   } else if (account.name.contains('Cash')) {
  //     iconData = Icons.payments_outlined;
  //     iconBgColor = const Color(0xFFFFF8E1);
  //     iconColor = _goldenColor;
  //   } else {
  //     iconData = Icons.account_balance_outlined;
  //     iconBgColor = const Color(0xFFE8F5E9);
  //     iconColor = _greenColor;
  //   }

  //   return ListTile(
  //     contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
  //     leading: Container(
  //       padding: const EdgeInsets.all(8),
  //       decoration: BoxDecoration(
  //         color: iconBgColor,
  //         borderRadius: BorderRadius.circular(8),
  //       ),
  //       child: Icon(iconData, color: iconColor, size: 22),
  //     ),
  //     title: Text(
  //       account.name,
  //       style: const TextStyle(
  //         fontWeight: FontWeight.bold,
  //         fontSize: 15,
  //         color: Color(0xFF1A202C),
  //       ),
  //     ),
  //     subtitle: Text(
  //       account.subtitle,
  //       style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
  //     ),
  //     trailing: Text(
  //       account.balance,
  //       style: TextStyle(
  //         fontWeight: FontWeight.bold,
  //         fontSize: 15,
  //         color: account.isGolden ? _goldenColor : _greenColor,
  //       ),
  //     ),
  //   );
  // }

  Widget _buildTransactionTile(TransactionEntity tx) {
    IconData iconData;
    Color iconBgColor;
    Color iconColor;

    if (tx.title.contains('Salary')) {
      iconData = Icons.work_outline;
      iconBgColor = const Color(0xFFE3F2FD);
      iconColor = const Color(0xFF1976D2);
    } else if (tx.title.contains('Lunch')) {
      iconData = Icons.restaurant_outlined;
      iconBgColor = const Color(0xFFFFEBEE);
      iconColor = _redColor;
    } else {
      iconData = Icons.shopping_bag_outlined;
      iconBgColor = const Color(0xFFEDE7F6);
      iconColor = const Color(0xFF673AB7);
    }

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: iconBgColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(iconData, color: iconColor, size: 22),
      ),
      title: Text(
        tx.title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 15,
          color: Color(0xFF1A202C),
        ),
      ),
      subtitle: Text(
        tx.subtitle,
        style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
      ),
      trailing: Text(
        tx.amount,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 15,
          color: tx.isIncome ? _greenColor : _redColor,
        ),
      ),
    );
  }
}
