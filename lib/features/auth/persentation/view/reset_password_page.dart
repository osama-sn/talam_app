// هنا الكود يو اي بس علشان تمشي معايا فالشرح
// النسخه التانيه الجزء الكامل من الكود
import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:talam_app/core/helpers/app_validatore.dart';
import 'package:talam_app/core/utils/app_sizes.dart';
import 'package:talam_app/routes/app_router.gr.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';

@RoutePage()
class ResetPasswordPage extends StatefulWidget {
  final String email;

  const ResetPasswordPage({super.key, required this.email});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final _formKey = GlobalKey<FormState>();

  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'auth.login.password_required'.tr();
    }

    if (value.length < 8) {
      return 'auth.new_password.min_length_error'.tr();
    }

    return null;
  }

  void _backToLogin() {
    context.router.replaceAll([const LoginRoute()]);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text('auth.new_password.app_bar'.tr())),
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
                    _HeaderIcon(color: theme.colorScheme.primary),

                    SizedBox(height: AppSizes.m),

                    Text(
                      'auth.new_password.title'.tr(),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: AppSizes.xs),

                    Text(
                      'auth.new_password.subtitle'.tr(),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.grey600,
                      ),
                    ),

                    SizedBox(height: AppSizes.xl),

                    CustomTextField(
                      controller: _passwordController,
                      label: 'auth.new_password.new_label'.tr(),
                      hint: 'auth.new_password.new_hint'.tr(),
                      prefixIcon: const Icon(Icons.lock_outline),
                      isPassword: true,
                      validator: _validatePassword,
                      liveValidation: true,
                      showPasswordStrength: true,
                    ),

                    SizedBox(height: AppSizes.m),

                    CustomTextField(
                      controller: _confirmPasswordController,
                      label: 'auth.new_password.confirm_label'.tr(),
                      hint: 'auth.new_password.confirm_hint'.tr(),
                      prefixIcon: const Icon(Icons.lock_outline),
                      isPassword: true,
                      validator: (value) {
                        return AppValidators.validateConfirmPassword(
                          value,
                          _passwordController.text,
                        );
                      },
                      liveValidation: true,
                    ),

                    SizedBox(height: AppSizes.l),

                    const _PasswordRules(),

                    SizedBox(height: AppSizes.xl),

                    CustomButton(
                      text: 'auth.new_password.update_button'.tr(),
                      onPressed: () {},
                    ),

                    SizedBox(height: AppSizes.s),

                    CustomButton(
                      text: 'auth.new_password.return_login'.tr(),
                      variant: ButtonVariant.text,
                      onPressed: _backToLogin,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HeaderIcon extends StatelessWidget {
  final Color color;

  const _HeaderIcon({required this.color});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          Container(
            height: 92,
            width: 92,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.verified_user_outlined, color: color, size: 38),
          ),
          Container(
            height: 28,
            width: 28,
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.grey300),
            ),
            child: Icon(Icons.check_circle_outline, size: 18, color: color),
          ),
        ],
      ),
    );
  }
}

class _PasswordRules extends StatelessWidget {
  const _PasswordRules();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.all(AppSizes.m),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(AppSizes.rM),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline,
            size: AppSizes.iconS,
            color: theme.colorScheme.primary,
          ),
          SizedBox(height: AppSizes.s),
          _RuleText(text: 'auth.new_password.rule_length'.tr()),
          _RuleText(text: 'auth.new_password.rule_special'.tr()),
          _RuleText(text: 'auth.new_password.rule_case'.tr()),
        ],
      ),
    );
  }
}

class _RuleText extends StatelessWidget {
  final String text;

  const _RuleText({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: AppSizes.xs),
      child: Text(
        '- $text',
        style: Theme.of(
          context,
        ).textTheme.bodySmall?.copyWith(color: AppColors.grey600, height: 1.25),
      ),
    );
  }
}




// import 'package:auto_route/auto_route.dart';
// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:talam_app/core/helpers/app_validatore.dart';
// import 'package:talam_app/core/utils/app_sizes.dart';
// import 'package:talam_app/core/widgets/loading_overlay.dart';
// import 'package:talam_app/features/auth/persentation/cubit/forgot_password_cubit.dart';
// import 'package:talam_app/features/auth/persentation/cubit/forgot_password_state.dart';
// import 'package:talam_app/injection/injection_container.dart' as di;
// import 'package:talam_app/routes/app_router.gr.dart';

// import '../../../../core/theme/app_colors.dart';
// import '../../../../core/widgets/custom_button.dart';
// import '../../../../core/widgets/custom_text_field.dart';

// @RoutePage()
// class ResetPasswordPage extends StatefulWidget {
//   final String email;

//   const ResetPasswordPage({super.key, required this.email});

//   @override
//   State<ResetPasswordPage> createState() => _ResetPasswordPageState();
// }

// class _ResetPasswordPageState extends State<ResetPasswordPage> {
//   final _formKey = GlobalKey<FormState>();

//   final _passwordController = TextEditingController();
//   final _confirmPasswordController = TextEditingController();

//   @override
//   void dispose() {
//     _passwordController.dispose();
//     _confirmPasswordController.dispose();
//     super.dispose();
//   }

//   String? _validatePassword(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'auth.login.password_required'.tr();
//     }

//     if (value.length < 8) {
//       return 'auth.new_password.min_length_error'.tr();
//     }

//     return null;
//   }



//   void _backToLogin() {
//     context.router.replaceAll([const LoginRoute()]);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return BlocProvider(
//       create: (_) => di.sl<ForgotPasswordCubit>(),

//       child: BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
//         listener: (context, state) {
//           if (state.isPasswordUpdated) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                 content: Text('auth.new_password.success'.tr()),
//                 backgroundColor: Colors.green,
//               ),
//             );
//             context.router.replaceAll([const LoginRoute()]);
//           } else if (state.isFailure) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                 content: Text(
//                   state.message ?? 'auth.errors.unexpected_error'.tr(),
//                 ),
//                 backgroundColor: Colors.red,
//               ),
//             );
//           }
//         },
//         builder: (context, state) {
//           return LoadingOverlay(
//             isLoading: state.isLoading,
//             child: Scaffold(
//               appBar: AppBar(title: Text('auth.new_password.app_bar'.tr())),
//               body: SafeArea(
//                 child: Center(
//                   child: SingleChildScrollView(
//                     padding: EdgeInsets.all(AppSizes.l),
//                     child: ConstrainedBox(
//                       constraints: const BoxConstraints(maxWidth: 420),
//                       child: Form(
//                         key: _formKey,
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.stretch,
//                           children: [
//                             _HeaderIcon(color: theme.colorScheme.primary),

//                             SizedBox(height: AppSizes.m),

//                             Text(
//                               'auth.new_password.title'.tr(),
//                               textAlign: TextAlign.center,
//                               style: theme.textTheme.displaySmall?.copyWith(
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),

//                             SizedBox(height: AppSizes.xs),

//                             Text(
//                               'auth.new_password.subtitle'.tr(),
//                               textAlign: TextAlign.center,
//                               style: theme.textTheme.bodyMedium?.copyWith(
//                                 color: AppColors.grey600,
//                               ),
//                             ),

//                             SizedBox(height: AppSizes.xl),

//                             CustomTextField(
//                               controller: _passwordController,
//                               label: 'auth.new_password.new_label'.tr(),
//                               hint: 'auth.new_password.new_hint'.tr(),
//                               prefixIcon: const Icon(Icons.lock_outline),
//                               isPassword: true,
//                               validator: _validatePassword,
//                               liveValidation: true,
//                               showPasswordStrength: true,
//                             ),

//                             SizedBox(height: AppSizes.m),

//                             CustomTextField(
//                               controller: _confirmPasswordController,
//                               label: 'auth.new_password.confirm_label'.tr(),
//                               hint: 'auth.new_password.confirm_hint'.tr(),
//                               prefixIcon: const Icon(Icons.lock_outline),
//                               isPassword: true,
//                               validator: (value) {
//                                 return AppValidators.validateConfirmPassword(
//                                   value,
//                                   _passwordController.text,
//                                 );
//                               },
//                               liveValidation: true,
//                             ),

//                             SizedBox(height: AppSizes.l),

//                             const _PasswordRules(),

//                             SizedBox(height: AppSizes.xl),

//                             CustomButton(
//                               text: 'auth.new_password.update_button'.tr(),
//                               onPressed: (){
//                                 if (_formKey.currentState!.validate()) {
//                                   context.read<ForgotPasswordCubit>().updatePassword(
                                       
//                                         newPassword: _passwordController.text.trim(),
//                                       );
//                                 }
//                               },
//                             ),

//                             SizedBox(height: AppSizes.s),

//                             CustomButton(
//                               text: 'auth.new_password.return_login'.tr(),
//                               variant: ButtonVariant.text,
//                               onPressed: _backToLogin,
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// class _HeaderIcon extends StatelessWidget {
//   final Color color;

//   const _HeaderIcon({required this.color});

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Stack(
//         alignment: Alignment.bottomRight,
//         children: [
//           Container(
//             height: 92,
//             width: 92,
//             decoration: BoxDecoration(
//               color: color.withValues(alpha: 0.1),
//               shape: BoxShape.circle,
//             ),
//             child: Icon(Icons.verified_user_outlined, color: color, size: 38),
//           ),
//           Container(
//             height: 28,
//             width: 28,
//             decoration: BoxDecoration(
//               color: Theme.of(context).scaffoldBackgroundColor,
//               shape: BoxShape.circle,
//               border: Border.all(color: AppColors.grey300),
//             ),
//             child: Icon(Icons.check_circle_outline, size: 18, color: color),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _PasswordRules extends StatelessWidget {
//   const _PasswordRules();

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Container(
//       padding: EdgeInsets.all(AppSizes.m),
//       decoration: BoxDecoration(
//         color: theme.colorScheme.primary.withValues(alpha: 0.04),
//         borderRadius: BorderRadius.circular(AppSizes.rM),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Icon(
//             Icons.info_outline,
//             size: AppSizes.iconS,
//             color: theme.colorScheme.primary,
//           ),
//           SizedBox(height: AppSizes.s),
//           _RuleText(text: 'auth.new_password.rule_length'.tr()),
//           _RuleText(text: 'auth.new_password.rule_special'.tr()),
//           _RuleText(text: 'auth.new_password.rule_case'.tr()),
//         ],
//       ),
//     );
//   }
// }

// class _RuleText extends StatelessWidget {
//   final String text;

//   const _RuleText({required this.text});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.only(top: AppSizes.xs),
//       child: Text(
//         '- $text',
//         style: Theme.of(
//           context,
//         ).textTheme.bodySmall?.copyWith(color: AppColors.grey600, height: 1.25),
//       ),
//     );
//   }
// }
