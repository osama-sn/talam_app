import 'package:dartz/dartz.dart';
import 'package:talam_app/core/error/error_mapper.dart';
import 'package:talam_app/core/error/failures.dart';
import 'package:talam_app/features/auth/data/datasource/fogot_password_datasource.dart';
import 'package:talam_app/features/auth/repository/forgot_password_repo.dart';

class ForgotPasswordRepoImp implements ForgotPasswordRepository {
  final ForgotPasswordDatasource forgotPasswordDatasource;
  ForgotPasswordRepoImp(this.forgotPasswordDatasource);
  @override
  Future<Either<Failure, void>> sendOtpToEmail(String email) async {
    try {
      await forgotPasswordDatasource.sendOtpToEmail(email);
      return const Right(null);
    } catch (e) {
      return Left(ErrorMapper.map(e));
    }
  }

  @override
  Future<Either<Failure, void>> verifyEmailOtp({required String email, required String token}) async {
    try {
      await forgotPasswordDatasource.verifyEmailOtp(email: email, token: token);
      return const Right(null);
    } catch (e) {
      return Left(ErrorMapper.map(e));
    }
  }

  
  @override
  Future<Either<Failure, void>> updatePassword({required String newPassword}) async {
    try {
      await forgotPasswordDatasource.updatePassword(newPassword: newPassword);
      return const Right(null);
    } catch (e) {
      return Left(ErrorMapper.map(e));
    }
  }

}
