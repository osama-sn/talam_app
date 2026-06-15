import 'package:talam_app/core/bloc/base_state.dart';

class ForgotPasswordState extends BaseState {
  final String email;
  final bool isOtpSent;
  final bool isOtpVerified;
  final bool isPasswordUpdated;
  const ForgotPasswordState({
    super.status,
    super.message,
    this.email = '',
    this.isOtpSent = false,
    this.isOtpVerified = false,
    this.isPasswordUpdated = false,
  });

  ForgotPasswordState copyWith({
    Status? status,
    String? message,
    String? email,
    bool? isOtpSent,
    bool? isOtpVerified,
    bool? isPasswordUpdated,
  }) {
    return ForgotPasswordState(
      status: status ?? this.status,
      message: message ?? this.message,
      email: email ?? this.email,
      isOtpSent: isOtpSent ?? this.isOtpSent,
      isOtpVerified: isOtpVerified ?? this.isOtpVerified,
      isPasswordUpdated: isPasswordUpdated ?? this.isPasswordUpdated,
    );
  }

  @override
  List<Object?> get props => [
    status,
    message,
    email,
    isOtpSent,
    isOtpVerified,
    isPasswordUpdated,
  ];
}
