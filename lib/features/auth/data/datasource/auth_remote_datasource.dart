import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:talam_app/core/services/subapase_service.dart';

import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> signIn({required String email, required String password});

  Future<UserModel> signUp({
    required String email,
    required String password,
    required String name,
    required String role,
  });

  Future<void> signOut();

  Future<void> resetPassword(String email);

  UserModel? getCurrentUser();

  Future<UserModel?> verifyOTP({required String email, required String token});

  Future<void> resendOTP({required String email});

  Stream<bool> authStateChanges();
}

class AuthRemoteDatasourceImpl implements AuthRemoteDataSource {
  final SupabaseService _supabaseService;
  AuthRemoteDatasourceImpl(this._supabaseService);

  GoTrueClient get _auth => _supabaseService.auth;

  UserModel _mapUser(User user) => UserModel.fromAuthUser(user);
  @override
  Future<UserModel> signIn({
    required String email,
    required String password,
  }) async {
    final response = await _auth.signInWithPassword(
      email: email,
      password: password,
    );
    final user = response.user;
    if (user == null) {
      throw Exception("invalid credentials");
    }
    return _mapUser(response.user!);
  }

  @override
  Future<UserModel> signUp({
    required String email,
    required String password,
    required String name,
    required String role,
  }) async {
    final response = await _auth.signUp(
      email: email,
      password: password,
      data: {'full_name': name, 'role': role},
    );
    final user = response.user;

    if (user == null) {
      throw AuthException("Registration failed");
    }
    if(user.identities?.isEmpty ?? false){
      throw AuthException("Email already in use");
    }
    return _mapUser(user);
  }
  @override
  Future<void> signOut() async {
    await _auth.signOut();
  }

  @override
  Future<UserModel?> verifyOTP({required String email, required String token}) async {
    final response = await _auth.verifyOTP(
      email: email,
      token: token,
      type: OtpType.signup,
    );
    final user = response.user;
    if (user == null) {
      throw Exception("Invalid OTP");
    }
    return _mapUser(user);
  }
  @override
  Future<void> resendOTP({required String email}) async {
    await _auth.resend(
      email: email,
      type: OtpType.signup,
    );
  }
  @override
  Stream<bool> authStateChanges() {
    return _auth.onAuthStateChange.map((event) => event.session != null);
  }
  @override
  UserModel? getCurrentUser() {
    final user = _auth.currentUser;
    if (user == null) return null;
    return _mapUser(user);
  }
  
  @override
  Future<void> resetPassword(String email) {
    // TODO: implement resetPassword
    throw UnimplementedError();
  }
}
