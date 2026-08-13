import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/login_cubit.dart';
import '../../domain/entity/login_arg.dart';
import '../../../../../core/values/dimension.dart';
import '../../../../../core/values/spacing.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key, required this.arg});
  final LoginArg arg;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (_) => LoginCubit())],
      child: LoginView(arg: arg),
    );
  }
}

class LoginView extends StatefulWidget {
  const LoginView({super.key, required this.arg});
  final LoginArg arg;

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // final loginCubit = context.read<LoginCubit>();
    return MultiBlocListener(
      listeners: [
        BlocListener<LoginCubit, LoginState>(
          listener: (context, state) {
            // Handle state changes here
          },
        ),
      ],
      child: Scaffold(
        body: Container(
          width: double.infinity,
          decoration: BoxDecoration(color: theme.colorScheme.surface),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Use Fingerprint to unlock',
                style: theme.textTheme.headlineMedium,
              ),
              SSpacing.megaH,
              Icon(
                Icons.fingerprint,
                size: SDimension.logoSize,
                color: theme.colorScheme.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
