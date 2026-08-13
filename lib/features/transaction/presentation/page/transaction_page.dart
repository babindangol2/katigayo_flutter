import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/transaction_cubit.dart';
import '../../domain/entity/transaction_arg.dart';
import '../../../../../core/values/dimension.dart';
import '../../../../../core/values/spacing.dart';

class TransactionPage extends StatelessWidget {
  const TransactionPage({super.key, required this.arg});
  final TransactionArg arg;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (_) => TransactionCubit())],
      child: TransactionView(arg: arg),
    );
  }
}

class TransactionView extends StatefulWidget {
  const TransactionView({super.key, required this.arg});
  final TransactionArg arg;

  @override
  State<TransactionView> createState() => _TransactionViewState();
}

class _TransactionViewState extends State<TransactionView> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // final transactionCubit = context.read<TransactionCubit>();
    return MultiBlocListener(
      listeners: [
        BlocListener<TransactionCubit, TransactionState>(
          listener: (context, state) {
            // Handle state changes here
          },
        ),
      ],
      child: Scaffold(
        appBar: AppBar(title: const Text('TRANSACTIONS'), centerTitle: true),
        body: Column(
          children: [
            SSpacing.lgH,
            _buildFilterButtons(theme),
            SSpacing.lgH,
            Expanded(
              child: ListView(
                padding: SSpacing.mdMarginW,
                children: [
                  _buildTransactionItem(
                    theme,
                    date: '10 Aug 2026',
                    title: 'Salary',
                    account: 'NIC Asia',
                    amount: '+50,000',
                    isCredit: true,
                    icon: Icons.currency_rupee, // Placeholder icon
                  ),
                  SSpacing.smH,
                  _buildTransactionItem(
                    theme,
                    date: '10 Aug 2026',
                    title: 'Lunch',
                    account: 'NIC Asia',
                    amount: '-500',
                    isCredit: false,
                    icon: Icons.shopping_bag_outlined, // Placeholder icon
                  ),
                  SSpacing.smH,
                  _buildTransactionItem(
                    theme,
                    date: '10 Aug 2026',
                    title: 'Shopping',
                    account: 'NIC Asia',
                    amount: '-2,000',
                    isCredit: false,
                    icon: Icons.shopping_cart_outlined, // Placeholder icon
                  ),
                  SSpacing.smH,
                  _buildTransactionItem(
                    theme,
                    date: '11 Aug 2026',
                    title: 'Lent to Ram',
                    account: 'Cash',
                    amount: '-5,000',
                    isCredit: false,
                    icon: Icons.person_outline, // Placeholder icon
                  ),
                  SSpacing.smH,
                  _buildTransactionItem(
                    theme,
                    date: '12 Aug 2026',
                    title: 'Ram Returned',
                    account: 'Cash',
                    amount: '+2,000',
                    isCredit: true,
                    icon: Icons.person, // Placeholder icon
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterButtons(ThemeData theme) {
    final List<String> filters = [
      'All',
      'Income',
      'Expense',
      'Debt',
      'Transfer',
    ];
    return SizedBox(
      height: SDimension.superSize,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: SSpacing.lgMarginW,
        itemCount: filters.length,
        itemBuilder: (context, index) {
          return ChoiceChip(
            label: Text(filters[index]),
            selected: _selectedIndex == index,
            onSelected: (bool selected) {
              setState(() {
                _selectedIndex = selected ? index : _selectedIndex;
              });
            },
            padding: SSpacing.mdMarginW,
          );
        },
        separatorBuilder: (BuildContext context, int index) {
          return SSpacing.smW;
        },
      ),
    );
  }

  Widget _buildTransactionItem(
    ThemeData theme, {
    required String date,
    required String title,
    required String account,
    required String amount,
    required bool isCredit,
    required IconData icon,
  }) {
    return Card(
      margin: SSpacing.xxsMargin,
      child: Padding(
        padding: SSpacing.lgMargin,
        child: Row(
          children: [
            Icon(icon, size: SDimension.xl),
            SSpacing.mdW,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    date,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  SSpacing.xxsH,
                  Text(title, style: theme.textTheme.titleMedium),
                  SSpacing.xxsH,
                  Text(
                    account,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              amount,
              style: theme.textTheme.titleMedium?.copyWith(
                color: isCredit ? Colors.green : Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
