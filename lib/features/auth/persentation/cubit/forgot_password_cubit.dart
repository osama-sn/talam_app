import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talam_app/core/bloc/base_state.dart';
import 'package:talam_app/features/auth/persentation/cubit/forgot_password_state.dart';
import 'package:talam_app/features/auth/repository/forgot_password_repo.dart';

class ForgotPasswordCubit  extends Cubit<ForgotPasswordState>{

  final ForgotPasswordRepository forgotPasswordRepository;
  ForgotPasswordCubit(this.forgotPasswordRepository) : super(const ForgotPasswordState());

  Future<void> sendOtpToEmail(String email) async {
    emit(state.copyWith(status: Status.loading,));
    final result = await forgotPasswordRepository.sendOtpToEmail(email);
    
    result.fold(
          (failure) => emit(state.copyWith(status: Status.failure, message: failure.message)),
          (_) => emit(state.copyWith(status: Status.success, isOtpSent: true, email: email)),
    );
  }

  Future<void> verifyEmailOtp({required String email, required String token}) async {
    emit(state.copyWith(status: Status.loading,));
    final result = await forgotPasswordRepository.verifyEmailOtp(email: email, token: token);
    
    result.fold(
          (failure) => emit(state.copyWith(status: Status.failure, message: failure.message)),
          (_) => emit(state.copyWith(status: Status.success,email: email, isOtpVerified: true)),
    );
  }
  Future<void> updatePassword({required String newPassword}) async {
    emit(state.copyWith(status: Status.loading,));
    final result = await forgotPasswordRepository.updatePassword(newPassword: newPassword);
    
    result.fold(
          (failure) => emit(state.copyWith(status: Status.failure, message: failure.message)),
          (_) => emit(state.copyWith(status: Status.success, isPasswordUpdated: true)),
    );
  }

} 