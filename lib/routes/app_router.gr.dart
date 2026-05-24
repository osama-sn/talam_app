// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i6;
import 'package:flutter/material.dart' as _i7;
import 'package:talam_app/features/auth/persentation/view/login.dart' as _i2;
import 'package:talam_app/features/auth/persentation/view/otp.dart' as _i3;
import 'package:talam_app/features/auth/persentation/view/register.dart' as _i4;
import 'package:talam_app/features/auth/persentation/view/splash.dart' as _i5;
import 'package:talam_app/features/home/home.dart' as _i1;

/// generated route for
/// [_i1.InstractorHomePage]
class InstractorHomeRoute extends _i6.PageRouteInfo<void> {
  const InstractorHomeRoute({List<_i6.PageRouteInfo>? children})
    : super(InstractorHomeRoute.name, initialChildren: children);

  static const String name = 'InstractorHomeRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return const _i1.InstractorHomePage();
    },
  );
}

/// generated route for
/// [_i2.LoginPage]
class LoginRoute extends _i6.PageRouteInfo<void> {
  const LoginRoute({List<_i6.PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return const _i2.LoginPage();
    },
  );
}

/// generated route for
/// [_i3.OTPVerificationPage]
class OTPVerificationRoute extends _i6.PageRouteInfo<OTPVerificationRouteArgs> {
  OTPVerificationRoute({
    _i7.Key? key,
    required String email,
    List<_i6.PageRouteInfo>? children,
  }) : super(
         OTPVerificationRoute.name,
         args: OTPVerificationRouteArgs(key: key, email: email),
         initialChildren: children,
       );

  static const String name = 'OTPVerificationRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OTPVerificationRouteArgs>();
      return _i3.OTPVerificationPage(key: args.key, email: args.email);
    },
  );
}

class OTPVerificationRouteArgs {
  const OTPVerificationRouteArgs({this.key, required this.email});

  final _i7.Key? key;

  final String email;

  @override
  String toString() {
    return 'OTPVerificationRouteArgs{key: $key, email: $email}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! OTPVerificationRouteArgs) return false;
    return key == other.key && email == other.email;
  }

  @override
  int get hashCode => key.hashCode ^ email.hashCode;
}

/// generated route for
/// [_i4.SignUpPage]
class SignUpRoute extends _i6.PageRouteInfo<void> {
  const SignUpRoute({List<_i6.PageRouteInfo>? children})
    : super(SignUpRoute.name, initialChildren: children);

  static const String name = 'SignUpRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return const _i4.SignUpPage();
    },
  );
}

/// generated route for
/// [_i5.SplashPage]
class SplashRoute extends _i6.PageRouteInfo<void> {
  const SplashRoute({List<_i6.PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return const _i5.SplashPage();
    },
  );
}

/// generated route for
/// [_i1.StudenHomePage]
class StudenHomeRoute extends _i6.PageRouteInfo<void> {
  const StudenHomeRoute({List<_i6.PageRouteInfo>? children})
    : super(StudenHomeRoute.name, initialChildren: children);

  static const String name = 'StudenHomeRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return const _i1.StudenHomePage();
    },
  );
}
