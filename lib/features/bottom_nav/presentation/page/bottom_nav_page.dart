// bottom_nav_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:katigayo_flutter/features/bottom_nav/presentation/widget/bottom_nav_widget.dart';
import 'package:katigayo_flutter/features/dashboard/presentation/page/dashboard_page.dart';
import 'package:katigayo_flutter/features/transaction/domain/entity/transaction_arg.dart';
import 'package:katigayo_flutter/features/transaction/presentation/page/transaction_page.dart';
import '../../../dashboard/domain/entity/dashboard_arg.dart';
import '../cubit/bottom_nav_cubit.dart';

class BottomNavPage extends StatelessWidget {
  const BottomNavPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BottomNavCubit(),
      child: const BottomNavView(),
    );
  }
}

class BottomNavView extends StatelessWidget {
  const BottomNavView({super.key});

  // Order here must match kBottomNavItems: 0=Home 1=Transactions 2=Reports 3=More
  static final List<Widget> _tabs = [
    const DashboardPage(arg: DashboardArg()),
    TransactionPage(arg: TransactionArg()),
    // const _PlaceholderTab(label: 'Transactions'),
    const _PlaceholderTab(label: 'Reports'),
    const _PlaceholderTab(label: 'More'),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BottomNavCubit, BottomNavState>(
      builder: (context, state) {
        return Scaffold(
          body: IndexedStack(index: state.selectedIndex, children: _tabs),
          bottomNavigationBar: BottomNavBarWidget(
            selectedIndex: state.selectedIndex,
            onTabSelected: (index) =>
                context.read<BottomNavCubit>().changeTab(index),
            onAddTap: () {
              // TODO: navigate to Add Transaction page once it's built.
              // e.g. Navigator.of(context).pushNamed(AddTransactionPage.routeName);
            },
          ),
        );
      },
    );
  }
}

/// Temporary stand-in for tabs that don't have a real feature yet.
/// Replace each with its actual feature page (e.g. TransactionsPage)
/// as you build it in your week 4-6 tasks.
class _PlaceholderTab extends StatelessWidget {
  const _PlaceholderTab({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F6),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          label.toUpperCase(),
          style: const TextStyle(
            color: Color(0xFF1E3A8A),
            fontWeight: FontWeight.w800,
            fontSize: 18,
            letterSpacing: 1.2,
          ),
        ),
      ),
      body: Center(
        child: Text(
          '$label — coming soon',
          style: TextStyle(color: Colors.grey.shade500, fontSize: 14),
        ),
      ),
    );
  }
}
