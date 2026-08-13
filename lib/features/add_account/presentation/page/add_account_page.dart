import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:katigayo_flutter/features/add_account/domain/entity/add_account_arg.dart';
import 'package:katigayo_flutter/features/add_account/presentation/cubit/add_account_cubit.dart';

enum AccountType { bank, wallet, cash }

class AddAccountPage extends StatelessWidget {
  const AddAccountPage({super.key, required this.arg});

  final AddAccountArg arg;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (_) => AddAccountCubit())],
      child: AddAccountView(arg: arg),
    );
  }
}

class AddAccountView extends StatefulWidget {
  const AddAccountView({super.key, required this.arg});
  final AddAccountArg arg;
  @override
  State<AddAccountView> createState() => _AddAccountViewState();
}

class _AddAccountViewState extends State<AddAccountView> {
  final _bankNameController = TextEditingController();
  final _accountNumberController = TextEditingController();
  final _initialBalanceController = TextEditingController();

  AccountType _selectedType = AccountType.bank;
  bool _isDefaultAccount = true;

  @override
  void dispose() {
    _bankNameController.dispose();
    _accountNumberController.dispose();
    _initialBalanceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Colors pulled to roughly match the reference design.
    const backgroundColor = Color(0xFFF6F1E7);
    const fieldFillColor = Color(0xFFFBF8F1);
    const fieldBorderColor = Color(0xFFDDD3C0);
    const labelColor = Color(0xFF6B6355);
    const saveButtonColor = Color(0xFF3E6B4A);
    const selectedChipBorder = Color(0xFF4A6FA5);
    const selectedChipFill = Color(0xFFE7EEF7);

    return MultiBlocListener(
      listeners: [
        BlocListener<AddAccountCubit, AddAccountState>(
          listener: (context, state) {
            // TODO: handle success/error/loading states (e.g. show snackbar, pop page)
          },
        ),
      ],
      child: Scaffold(
        backgroundColor: backgroundColor,
        appBar: AppBar(
          backgroundColor: backgroundColor,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black87),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          title: Text(
            'ADD ACCOUNT',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
              color: Colors.black87,
            ),
          ),
          centerTitle: false,
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh, color: Colors.black54),
              onPressed: () {
                setState(() {
                  _bankNameController.clear();
                  _accountNumberController.clear();
                  _initialBalanceController.clear();
                  _selectedType = AccountType.bank;
                  _isDefaultAccount = true;
                });
              },
            ),
          ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SectionLabel('Type', color: labelColor),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _TypeChip(
                      label: 'Bank',
                      isSelected: _selectedType == AccountType.bank,
                      selectedBorder: selectedChipBorder,
                      selectedFill: selectedChipFill,
                      borderColor: fieldBorderColor,
                      onTap: () =>
                          setState(() => _selectedType = AccountType.bank),
                    ),
                    const SizedBox(width: 10),
                    _TypeChip(
                      label: 'Wallet',
                      isSelected: _selectedType == AccountType.wallet,
                      selectedBorder: selectedChipBorder,
                      selectedFill: selectedChipFill,
                      borderColor: fieldBorderColor,
                      onTap: () =>
                          setState(() => _selectedType = AccountType.wallet),
                    ),
                    const SizedBox(width: 10),
                    _TypeChip(
                      label: 'Cash',
                      isSelected: _selectedType == AccountType.cash,
                      selectedBorder: selectedChipBorder,
                      selectedFill: selectedChipFill,
                      borderColor: fieldBorderColor,
                      onTap: () =>
                          setState(() => _selectedType = AccountType.cash),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                _SectionLabel('Bank Name', color: labelColor),
                const SizedBox(height: 8),
                _RoundedTextField(
                  controller: _bankNameController,
                  hintText: 'Enter bank name',
                  fillColor: fieldFillColor,
                  borderColor: fieldBorderColor,
                ),
                const SizedBox(height: 20),

                _SectionLabel('Account Number', color: labelColor),
                const SizedBox(height: 8),
                _RoundedTextField(
                  controller: _accountNumberController,
                  hintText: 'Enter account number',
                  fillColor: fieldFillColor,
                  borderColor: fieldBorderColor,
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 20),

                _SectionLabel('Initial Balance', color: labelColor),
                const SizedBox(height: 8),
                _RoundedTextField(
                  controller: _initialBalanceController,
                  hintText: 'Rs. 0',
                  fillColor: fieldFillColor,
                  borderColor: fieldBorderColor,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                ),
                const SizedBox(height: 24),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Set as default account',
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: Colors.black87,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Switch(
                      value: _isDefaultAccount,
                      activeColor: Colors.white,
                      activeTrackColor: const Color(0xFF3D5A80),
                      onChanged: (value) =>
                          setState(() => _isDefaultAccount = value),
                    ),
                  ],
                ),
                const SizedBox(height: 32),

                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: saveButtonColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    onPressed: _onSavePressed,
                    child: const Text(
                      'Save Account',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onSavePressed() {
    // TODO: replace with actual cubit call, e.g.
    // context.read<AddAccountCubit>().saveAccount(
    //   type: _selectedType,
    //   bankName: _bankNameController.text,
    //   accountNumber: _accountNumberController.text,
    //   initialBalance: double.tryParse(_initialBalanceController.text) ?? 0,
    //   isDefault: _isDefaultAccount,
    // );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text, {required this.color});
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(color: color, fontSize: 14, fontWeight: FontWeight.w600),
    );
  }
}

class _TypeChip extends StatelessWidget {
  const _TypeChip({
    required this.label,
    required this.isSelected,
    required this.selectedBorder,
    required this.selectedFill,
    required this.borderColor,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final Color selectedBorder;
  final Color selectedFill;
  final Color borderColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? selectedFill : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isSelected ? selectedBorder : borderColor,
              width: isSelected ? 1.4 : 1,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? selectedBorder : Colors.black87,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}

class _RoundedTextField extends StatelessWidget {
  const _RoundedTextField({
    required this.controller,
    required this.hintText,
    required this.fillColor,
    required this.borderColor,
    this.keyboardType,
  });

  final TextEditingController controller;
  final String hintText;
  final Color fillColor;
  final Color borderColor;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(fontSize: 15, color: Colors.black87),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: Colors.black38),
        filled: true,
        fillColor: fillColor,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFF4A6FA5), width: 1.4),
        ),
      ),
    );
  }
}
