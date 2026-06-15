import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talam_app/core/utils/app_sizes.dart';
import 'package:talam_app/core/widgets/loading_overlay.dart';
import 'package:talam_app/features/auth/persentation/cubit/forgot_password_cubit.dart';
import 'package:talam_app/features/auth/persentation/cubit/forgot_password_state.dart';
import 'package:talam_app/injection/injection_container.dart' as di;

import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../routes/app_router.gr.dart';

@RoutePage()
class ForgotPasswordOtpPage extends StatefulWidget {
  final String email;

  const ForgotPasswordOtpPage({super.key, required this.email});

  @override
  State<ForgotPasswordOtpPage> createState() => _ForgotPasswordOtpPageState();
}

class _ForgotPasswordOtpPageState extends State<ForgotPasswordOtpPage> {
  final _formKey = GlobalKey<FormState>();
  final _otpController = TextEditingController();
  Timer? _timer;
  int _secondsRemaining = 60;

  @override
  void initState() {
    super.initState();
    _startCooldown();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _otpController.dispose();
    super.dispose();
  }

  void _startCooldown() {
    _timer?.cancel();
    setState(() => _secondsRemaining = 60);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining <= 1) {
        timer.cancel();
        setState(() => _secondsRemaining = 0);
      } else {
        setState(() => _secondsRemaining--);
      }
    });
  }

  String? _validateOtp(String? value) {
    final otp = value?.trim() ?? '';

    if (otp.length != 6) {
      return 'auth.otp.invalid_code'.tr();
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocProvider(
      create: (_) => di.sl<ForgotPasswordCubit>(),
      child: BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
        listener: (context, state) {
          if (state.isOtpVerified) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('auth.forgot.otp_verified'.tr()),
                backgroundColor: Colors.green,
              ),
            );
            context.router.push(ResetPasswordRoute(email: widget.email));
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
              appBar: AppBar(title: Text('auth.forgot.otp_title'.tr())),
              body: SafeArea(
                child: Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(AppSizes.l),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 420),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Icon(
                              Icons.password_outlined,
                              size: 80,
                              color: theme.colorScheme.primary,
                            ),
                            SizedBox(height: AppSizes.m),
                            Text(
                              'auth.forgot.otp_title'.tr(),
                              style: theme.textTheme.displaySmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: AppSizes.s),
                            Text(
                              'auth.forgot.otp_subtitle'.tr(
                                namedArgs: {'email': widget.email},
                              ),
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: Colors.grey,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: AppSizes.xxl),
                            CustomTextField(
                              controller: _otpController,
                              label: 'auth.otp.code_label'.tr(),
                              hint: 'auth.otp.code_hint'.tr(),
                              prefixIcon: const Icon(Icons.pin_outlined),
                              keyboardType: TextInputType.number,
                              validator: _validateOtp,
                              liveValidation: true,
                              onChanged: (value) {
                                if (value.length > 6) {
                                  _otpController.text = value.substring(0, 6);
                                  _otpController.selection =
                                      TextSelection.fromPosition(
                                        TextPosition(
                                          offset: _otpController.text.length,
                                        ),
                                      );
                                }
                              },
                            ),
                            SizedBox(height: AppSizes.l),
                            CustomButton(
                              text: 'auth.otp.verify_button'.tr(),
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  context
                                      .read<ForgotPasswordCubit>()
                                      .verifyEmailOtp(
                                        email: widget.email,
                                        token: _otpController.text.trim(),
                                      );
                                }
                              },
                            ),
                            SizedBox(height: AppSizes.s),
                            CustomButton(
                              text: _secondsRemaining > 0
                                  ? 'auth.otp.resend_in'.tr(
                                      namedArgs: {
                                        'seconds': '$_secondsRemaining',
                                      },
                                    )
                                  : 'auth.otp.resend_button'.tr(),
                              variant: ButtonVariant.text,
                              isDisabled: _secondsRemaining > 0,
                              onPressed: () {
                                if (_secondsRemaining == 0) {
                                  context
                                      .read<ForgotPasswordCubit>()
                                      .sendOtpToEmail(widget.email);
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
            ),
          );
        },
      ),
    );
  }
}
