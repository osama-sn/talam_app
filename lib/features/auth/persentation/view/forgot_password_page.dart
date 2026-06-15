import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talam_app/core/widgets/loading_overlay.dart';
import 'package:talam_app/features/auth/persentation/cubit/forgot_password_cubit.dart';
import 'package:talam_app/features/auth/persentation/cubit/forgot_password_state.dart';
import 'package:talam_app/injection/injection_container.dart' as di;
import 'package:talam_app/routes/app_router.gr.dart';

import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';

@RoutePage()
class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocProvider(
      create: (_) => di.sl<ForgotPasswordCubit>(),
      child: BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
        listener: (context, state) {
          if (state.isOtpSent) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('auth.forgot.otp_sent'.tr()),
                backgroundColor: Colors.green,
              ),
            );
            context.router.push(
              ForgotPasswordOtpRoute(email: _emailController.text),
            );
          } else if (state.isFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.message ?? 'auth.errors.unexpected_error'.tr(),
                ),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          return LoadingOverlay(
            isLoading: state.isLoading,
            child: Scaffold(
              appBar: AppBar(title: Text('auth.forgot.title'.tr())),
              body: SafeArea(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Icon(
                            Icons.lock_reset_outlined,
                            size: 80,
                            color: theme.colorScheme.primary,
                          ),

                          const SizedBox(height: 20),

                          Text(
                            'auth.forgot.heading'.tr(),
                            textAlign: TextAlign.center,
                            style: theme.textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            'auth.forgot.subtitle'.tr(),
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: Colors.grey,
                            ),
                          ),

                          const SizedBox(height: 40),

                          CustomTextField(
                            controller: _emailController,
                            label: 'auth.login.email_label'.tr(),
                            hint: 'auth.login.email_hint'.tr(),
                            keyboardType: TextInputType.emailAddress,
                            prefixIcon: const Icon(Icons.email_outlined),
                            liveValidation: true,
                          ),

                          const SizedBox(height: 24),

                          CustomButton(
                            text: 'auth.forgot.send_button'.tr(),
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                context
                                    .read<ForgotPasswordCubit>()
                                    .sendOtpToEmail(
                                      _emailController.text.trim(),
                                    );
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
