// انا هنا كاتب الكود الخاص بالتصميم ع تمشي
// معايا ف الفيديو وتضيف الكيوبت بدون
//ماتضيغ وقتلك ف عمل التصميم من الصفر
import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talam_app/core/utils/app_sizes.dart';
import 'package:talam_app/core/widgets/loading_overlay.dart';
import 'package:talam_app/features/auth/persentation/cubit/auth_cubit.dart';
import 'package:talam_app/features/auth/persentation/cubit/auth_states.dart';
import 'package:talam_app/features/auth/persentation/view/splash.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';

@RoutePage()
class OTPVerificationPage extends StatefulWidget {
  final String email;

  const OTPVerificationPage({super.key, required this.email});

  @override
  State<OTPVerificationPage> createState() => _OTPVerificationPageState();
}

class _OTPVerificationPageState extends State<OTPVerificationPage> {
  final _formKey = GlobalKey<FormState>();
  final _codeController = TextEditingController();

  Timer? _timer;
  int _secondsRemaining = 60;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();

    setState(() {
      _secondsRemaining = 60;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;

      setState(() {
        if (_secondsRemaining > 0) {
          _secondsRemaining--;
        } else {
          _timer?.cancel();
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    
        return LoadingOverlay(
          isLoading: false,
          child: Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              iconTheme: IconThemeData(color: Theme.of(context).primaryColor),
            ),

            body: SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: AppSizes.l),

                child: Form(
                  key: _formKey,

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'auth.otp.title'.tr(),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.displaySmall
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),

                      SizedBox(height: AppSizes.s),

                      Text(
                        'auth.otp.subtitle'.tr(
                          namedArgs: {'email': widget.email},
                        ),
                        textAlign: TextAlign.center,
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium?.copyWith(color: Colors.grey),
                      ),

                      SizedBox(height: AppSizes.xxl),

                      CustomTextField(
                        controller: _codeController,
                        label: 'auth.otp.code_label'.tr(),
                        hint: 'auth.otp.code_hint'.tr(),
                        prefixIcon: const Icon(Icons.security_outlined),
                        keyboardType: TextInputType.number,

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'auth.otp.code_hint'.tr();
                          }

                          if (value.length != 6) {
                            return 'auth.otp.invalid_code'.tr();
                          }

                          return null;
                        },
                      ),

                      SizedBox(height: AppSizes.xl),

                      CustomButton(
                        text: 'auth.otp.verify_button'.tr(),
                        onPressed: () {
                         
                        },
                      ),

                      SizedBox(height: AppSizes.xl),

                      CustomButton(
                        text: _secondsRemaining > 0
                            ? 'auth.otp.resend_in'.tr(
                                namedArgs: {'seconds': '$_secondsRemaining'},
                              )
                            : 'auth.otp.resend_button'.tr(),
                        onPressed: _secondsRemaining > 0
                            ? null
                            : () {
                                context.read<AuthCubit>().resendOTP(
                                  email: widget.email,
                                );
                                _startTimer();
                              },

                        variant: ButtonVariant.text,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      }
    
  
}


// import 'dart:async';

// import 'package:auto_route/auto_route.dart';
// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:talam_app/core/utils/app_sizes.dart';
// import 'package:talam_app/core/widgets/loading_overlay.dart';
// import 'package:talam_app/features/auth/persentation/cubit/auth_cubit.dart';
// import 'package:talam_app/features/auth/persentation/cubit/auth_states.dart';
// import 'package:talam_app/features/auth/persentation/view/splash.dart';
// import '../../../../core/widgets/custom_button.dart';
// import '../../../../core/widgets/custom_text_field.dart';

// @RoutePage()
// class OTPVerificationPage extends StatefulWidget {
//   final String email;

//   const OTPVerificationPage({super.key, required this.email});

//   @override
//   State<OTPVerificationPage> createState() => _OTPVerificationPageState();
// }

// class _OTPVerificationPageState extends State<OTPVerificationPage> {
//   final _formKey = GlobalKey<FormState>();
//   final _codeController = TextEditingController();

//   Timer? _timer;
//   int _secondsRemaining = 60;

//   @override
//   void initState() {
//     super.initState();
//     _startTimer();
//   }

//   void _startTimer() {
//     _timer?.cancel();

//     setState(() {
//       _secondsRemaining = 60;
//     });

//     _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
//       if (!mounted) return;

//       setState(() {
//         if (_secondsRemaining > 0) {
//           _secondsRemaining--;
//         } else {
//           _timer?.cancel();
//         }
//       });
//     });
//   }

//   @override
//   void dispose() {
//     _timer?.cancel();
//     _codeController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<AuthCubit, AuthStates>(
//       listener: (context, state) {
//         if (state.isSuccess && state.isEmailVerified) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text('auth.otp.verified_success'.tr()),
//               backgroundColor: Colors.green,
//             ),
//           );
//           handleHomeNavigation(context, state);
//         } else if (state.isFailure) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text(
//                 state.message ?? 'auth.errors.unexpected_error'.tr(),
//               ),
//               backgroundColor: Colors.red,
//             ),
//           );
//         }
//       },
//       builder: (context, state) {
//         return LoadingOverlay(
//           isLoading: state.isLoading,
//           child: Scaffold(
//             appBar: AppBar(
//               backgroundColor: Colors.transparent,
//               elevation: 0,
//               iconTheme: IconThemeData(color: Theme.of(context).primaryColor),
//             ),

//             body: SafeArea(
//               child: SingleChildScrollView(
//                 padding: EdgeInsets.symmetric(horizontal: AppSizes.l),

//                 child: Form(
//                   key: _formKey,

//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.stretch,
//                     children: [
//                       Text(
//                         'auth.otp.title'.tr(),
//                         textAlign: TextAlign.center,
//                         style: Theme.of(context).textTheme.displaySmall
//                             ?.copyWith(fontWeight: FontWeight.bold),
//                       ),

//                       SizedBox(height: AppSizes.s),

//                       Text(
//                         'auth.otp.subtitle'.tr(
//                           namedArgs: {'email': widget.email},
//                         ),
//                         textAlign: TextAlign.center,
//                         style: Theme.of(
//                           context,
//                         ).textTheme.bodyMedium?.copyWith(color: Colors.grey),
//                       ),

//                       SizedBox(height: AppSizes.xxl),

//                       CustomTextField(
//                         controller: _codeController,
//                         label: 'auth.otp.code_label'.tr(),
//                         hint: 'auth.otp.code_hint'.tr(),
//                         prefixIcon: const Icon(Icons.security_outlined),
//                         keyboardType: TextInputType.number,

//                         validator: (value) {
//                           if (value == null || value.isEmpty) {
//                             return 'auth.otp.code_hint'.tr();
//                           }

//                           if (value.length != 6) {
//                             return 'auth.otp.invalid_code'.tr();
//                           }

//                           return null;
//                         },
//                       ),

//                       SizedBox(height: AppSizes.xl),

//                       CustomButton(
//                         text: 'auth.otp.verify_button'.tr(),
//                         onPressed: () {
//                           if (_formKey.currentState!.validate()) {
//                             context.read<AuthCubit>().verifyOTP(
//                               email: widget.email,
//                               token: _codeController.text.trim(),
//                             );
//                           }
//                         },
//                       ),

//                       SizedBox(height: AppSizes.xl),

//                       CustomButton(
//                         text: _secondsRemaining > 0
//                             ? 'auth.otp.resend_in'.tr(
//                                 namedArgs: {'seconds': '$_secondsRemaining'},
//                               )
//                             : 'auth.otp.resend_button'.tr(),
//                         onPressed: _secondsRemaining > 0
//                             ? null
//                             : () {
//                                 context.read<AuthCubit>().resendOTP(
//                                   email: widget.email,
//                                 );
//                                 _startTimer();
//                               },

//                         variant: ButtonVariant.text,
//                       ),
//                     ],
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
