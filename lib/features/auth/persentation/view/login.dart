// انا هنا كاتب الكود الخاص بالتصميم ع تمشي
// معايا ف الفيديو وتضيف الكيوبت بدون
//ماتضيغ وقتلك ف عمل التصميم من الصفر
import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talam_app/core/error/failures.dart';
import 'package:talam_app/core/helpers/app_validatore.dart';
import 'package:talam_app/core/utils/app_sizes.dart';
import 'package:talam_app/core/widgets/loading_overlay.dart';
import 'package:talam_app/features/auth/persentation/cubit/auth_cubit.dart';
import 'package:talam_app/features/auth/persentation/cubit/auth_states.dart';
import 'package:talam_app/features/auth/persentation/view/splash.dart';
import 'package:talam_app/routes/app_router.gr.dart';

import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';

@RoutePage()
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingOverlay(
      isLoading: false,
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: AppSizes.l),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Icon(
                      Icons.school_rounded,
                      size: 80,
                      color: Theme.of(context).primaryColor,
                    ),

                    SizedBox(height: AppSizes.m),

                    Text(
                      'auth.login.title'.tr(),
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      'auth.login.subtitle'.tr(),
                      textAlign: TextAlign.center,
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(color: Colors.grey),
                    ),

                    SizedBox(height: AppSizes.xxl),

                    CustomTextField(
                      controller: _emailController,
                      label: 'auth.login.email_label'.tr(),
                      hint: 'auth.login.email_hint'.tr(),
                      prefixIcon: const Icon(Icons.email_outlined),
                      keyboardType: TextInputType.emailAddress,
                      validator: AppValidators.validateEmail,
                      liveValidation: true,
                    ),

                    SizedBox(height: AppSizes.m),

                    CustomTextField(
                      controller: _passwordController,
                      label: 'auth.login.password_label'.tr(),
                      hint: 'auth.login.password_hint'.tr(),
                      prefixIcon: const Icon(Icons.lock_outline),
                      isPassword: true,
                      validator: AppValidators.validatePassword,
                      liveValidation: true,
                    ),

                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          // Navigate to forgot password
                        },
                        child: Text(
                          'auth.login.forgot_password'.tr(),
                          style: TextStyle(
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: AppSizes.l),

                    CustomButton(
                      text: 'auth.login.login_button'.tr(),
                      onPressed: () {},
                    ),

                    SizedBox(height: AppSizes.xl),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('auth.login.no_account'.tr()),
                        TextButton(
                          onPressed: () {
                            context.router.push(const SignUpRoute());
                          },
                          child: Text(
                            'auth.login.signup_link'.tr(),
                            style: TextStyle(
                              color: Theme.of(context).primaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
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

// import 'package:auto_route/auto_route.dart';
// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:talam_app/core/error/failures.dart';
// import 'package:talam_app/core/helpers/app_validatore.dart';
// import 'package:talam_app/core/utils/app_sizes.dart';
// import 'package:talam_app/core/widgets/loading_overlay.dart';
// import 'package:talam_app/features/auth/persentation/cubit/auth_cubit.dart';
// import 'package:talam_app/features/auth/persentation/cubit/auth_states.dart';
// import 'package:talam_app/features/auth/persentation/view/splash.dart';
// import 'package:talam_app/routes/app_router.gr.dart';

// import '../../../../core/widgets/custom_button.dart';
// import '../../../../core/widgets/custom_text_field.dart';

// @RoutePage()
// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});

//   @override
//   State<LoginPage> createState() => _LoginPageState();
// }

// class _LoginPageState extends State<LoginPage> {
//   final _formKey = GlobalKey<FormState>();

//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();

//   @override
//   void dispose() {
//     _emailController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<AuthCubit, AuthStates>(
//       listener: (context, state) {
//         if (state.isSuccess) {
//          handleHomeNavigation(context, state);
//         } else if (state.isFailure) {
//           if (state.failure is EmailNotConfirmedFailure) {
//             context.router.push(
//               OTPVerificationRoute(email: _emailController.text),
//             );
//           } else {
//             if (ModalRoute.of(context)?.isCurrent == true) {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(
//                   content: Text(
//                     state.message ?? 'auth.errors.unexpected_error'.tr(),
//                   ),
//                   backgroundColor: Colors.red,
//                 ),
//               );
//             }
//           }
//         }
//       },

//       builder: (context, state) {
//         return LoadingOverlay(
//           isLoading: state.isLoading,
//           child: Scaffold(
//             body: SafeArea(
//               child: Center(
//                 child: SingleChildScrollView(
//                   padding: EdgeInsets.symmetric(horizontal: AppSizes.l),
//                   child: Form(
//                     key: _formKey,
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.stretch,
//                       children: [
//                         Icon(
//                           Icons.school_rounded,
//                           size: 80,
//                           color: Theme.of(context).primaryColor,
//                         ),

//                         SizedBox(height: AppSizes.m),

//                         Text(
//                           'auth.login.title'.tr(),
//                           textAlign: TextAlign.center,
//                           style: Theme.of(context).textTheme.displaySmall
//                               ?.copyWith(fontWeight: FontWeight.bold),
//                         ),

//                         Text(
//                           'auth.login.subtitle'.tr(),
//                           textAlign: TextAlign.center,
//                           style: Theme.of(
//                             context,
//                           ).textTheme.bodyMedium?.copyWith(color: Colors.grey),
//                         ),

//                         SizedBox(height: AppSizes.xxl),

//                         CustomTextField(
//                           controller: _emailController,
//                           label: 'auth.login.email_label'.tr(),
//                           hint: 'auth.login.email_hint'.tr(),
//                           prefixIcon: const Icon(Icons.email_outlined),
//                           keyboardType: TextInputType.emailAddress,
//                           validator: AppValidators.validateEmail,
//                           liveValidation: true,
//                         ),

//                         SizedBox(height: AppSizes.m),

//                         CustomTextField(
//                           controller: _passwordController,
//                           label: 'auth.login.password_label'.tr(),
//                           hint: 'auth.login.password_hint'.tr(),
//                           prefixIcon: const Icon(Icons.lock_outline),
//                           isPassword: true,
//                           validator: AppValidators.validatePassword,
//                           liveValidation: true,
//                         ),

//                         Align(
//                           alignment: Alignment.centerRight,
//                           child: TextButton(
//                             onPressed: () {
//                               // Navigate to forgot password
//                             },
//                             child: Text(
//                               'auth.login.forgot_password'.tr(),
//                               style: TextStyle(
//                                 color: Theme.of(context).primaryColor,
//                               ),
//                             ),
//                           ),
//                         ),

//                         SizedBox(height: AppSizes.l),

//                         CustomButton(
//                           text: 'auth.login.login_button'.tr(),
//                           onPressed: () {
//                             if (_formKey.currentState!.validate()) {
//                               context.read<AuthCubit>().signIn(
//                                 email: _emailController.text,
//                                 password: _passwordController.text,
//                               );
//                             }
//                           },
//                         ),

//                         SizedBox(height: AppSizes.xl),

//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Text('auth.login.no_account'.tr()),
//                             TextButton(
//                               onPressed: () {
//                                 context.router.push(const SignUpRoute());
//                               },
//                               child: Text(
//                                 'auth.login.signup_link'.tr(),
//                                 style: TextStyle(
//                                   color: Theme.of(context).primaryColor,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
