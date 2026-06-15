import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:talam_app/core/services/subapase_service.dart';

class ForgotPasswordDatasource {

  final SupabaseService supabaseService;
  ForgotPasswordDatasource(this.supabaseService);
  GoTrueClient get auth => supabaseService.auth;

  Future<void> sendOtpToEmail(String email) async{
   await auth.resetPasswordForEmail(email);
  }


  Future<void > verifyEmailOtp({required String email, required String token}) async{
   final response = await auth.verifyOTP(
      email: email,
      token: token,
      type: OtpType.recovery,
    );
    if(response.user == null){
      throw Exception("Invalid OTP");
    }
  }

  Future<void> updatePassword ({required String newPassword}) async{
   await auth.updateUser(
      UserAttributes(
        password: newPassword,
      ),
    );
    await auth.signOut();
  }
}