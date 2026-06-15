import 'package:dartz/dartz.dart';
import 'package:talam_app/core/error/failures.dart';

abstract class ForgotPasswordRepository {
  Future<Either<Failure, void>> sendOtpToEmail(String email);
  Future<Either<Failure, void>> verifyEmailOtp({required String email, required String token});
  Future<Either<Failure, void>> updatePassword({required String newPassword});
}