import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../utils/app_sizes.dart';
class CustomTextField extends StatefulWidget {
  final String? label;
  final String? hint;
  final TextEditingController? controller;
  final bool isPassword;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool enabled;
  final int? maxLines;
  final void Function(String)? onChanged;

  // NEW
  final bool liveValidation;
  final bool showPasswordStrength;

  const CustomTextField({
    super.key,
    this.label,
    this.hint,
    this.controller,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.prefixIcon,
    this.suffixIcon,
    this.enabled = true,
    this.maxLines = 1,
    this.onChanged,

    // NEW
    this.liveValidation = false,
    this.showPasswordStrength = false,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _isPasswordVisible = false;

  String _value = '';

  // =========================
  // Helpers
  // =========================

  void togglePasswordVisibility() {
    setState(() {
      _isPasswordVisible = !_isPasswordVisible;
    });
  }

  bool get _isValidEmail {
    final emailRegex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');

    return emailRegex.hasMatch(_value);
  }

  PasswordStrength get _passwordStrength {
    final password = _value;

    if (password.isEmpty) {
      return PasswordStrength.none;
    }

    int score = 0;

    // طول الباسورد
    if (password.length >= 8) score++;

    // يحتوي على حروف كبيرة وصغيرة
    if (RegExp(r'(?=.*[A-Z])(?=.*[a-z])').hasMatch(password)) {
      score++;
    }

    // يحتوي على رقم
    if (RegExp(r'\d').hasMatch(password)) {
      score++;
    }

    // يحتوي على رمز خاص
    if (RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password)) {
      score++;
    }

    if (score <= 1) {
      return PasswordStrength.weak;
    } else if (score <= 3) {
      return PasswordStrength.medium;
    } else {
      return PasswordStrength.strong;
    }
  }

  Color _strengthColor(BuildContext context) {
    switch (_passwordStrength) {
      case PasswordStrength.weak:
        return Colors.redAccent;

      case PasswordStrength.medium:
        return Colors.orangeAccent;

      case PasswordStrength.strong:
        return Colors.green;

      default:
        return Colors.grey;
    }
  }

  String _strengthText() {
    switch (_passwordStrength) {
      case PasswordStrength.weak:
        return 'auth.password_strength.weak'.tr();

      case PasswordStrength.medium:
        return 'auth.password_strength.medium'.tr();

      case PasswordStrength.strong:
        return 'auth.password_strength.strong'.tr();

      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final isDark = theme.brightness == Brightness.dark;

    final isEmailField = widget.keyboardType == TextInputType.emailAddress;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // =========================
        // Label
        // =========================
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: theme.textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w600,
              color: isDark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryLight,
            ),
          ),

          SizedBox(height: AppSizes.xs),
        ],

        // =========================
        // Text Field
        // =========================
        TextFormField(
          controller: widget.controller,

          obscureText: widget.isPassword && !_isPasswordVisible,

          keyboardType: widget.keyboardType,

          validator: widget.validator,

          enabled: widget.enabled,

          maxLines: widget.isPassword ? 1 : widget.maxLines,

          style: theme.textTheme.bodyMedium,

          onChanged: (value) {
            setState(() {
              _value = value;
            });

            widget.onChanged?.call(value);
          },

          decoration: InputDecoration(
            hintText: widget.hint,

            hintStyle: theme.textTheme.bodyMedium?.copyWith(
              color: isDark ? AppColors.grey600 : AppColors.grey500,
            ),

            prefixIcon: widget.prefixIcon,

            // =========================
            // Dynamic Suffix
            // =========================
            suffixIcon: widget.isPassword
                ? IconButton(
                    onPressed: togglePasswordVisibility,
                    icon: Icon(
                      _isPasswordVisible
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                    ),
                  )
                : widget.liveValidation && isEmailField && _value.isNotEmpty
                ? Icon(
                    _isValidEmail ? Icons.check_circle : Icons.cancel,
                    color: _isValidEmail ? Colors.green : Colors.redAccent,
                  )
                : widget.suffixIcon,

            filled: true,

            fillColor: isDark ? AppColors.surfaceDark : AppColors.grey100,

            contentPadding: EdgeInsets.symmetric(
              horizontal: AppSizes.m,
              vertical: AppSizes.s,
            ),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.rM),
              borderSide: BorderSide.none,
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.rM),
              borderSide: BorderSide.none,
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.rM),
              borderSide: BorderSide(
                color: theme.colorScheme.primary,
                width: 1.5,
              ),
            ),

            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.rM),
              borderSide: BorderSide(
                color: theme.colorScheme.error,
                width: 1.5,
              ),
            ),
          ),
        ),

        // =========================
        // Password Strength
        // =========================
        if (widget.showPasswordStrength &&
            widget.isPassword &&
            _value.isNotEmpty) ...[
          SizedBox(height: AppSizes.s),

          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: LinearProgressIndicator(
                    minHeight: 6,
                    value: switch (_passwordStrength) {
                      PasswordStrength.weak => 0.3,

                      PasswordStrength.medium => 0.6,

                      PasswordStrength.strong => 1.0,

                      _ => 0,
                    },
                    backgroundColor: Colors.grey.shade300,
                    valueColor: AlwaysStoppedAnimation(_strengthColor(context)),
                  ),
                ),
              ),

              SizedBox(width: AppSizes.s),

              Text(
                _strengthText(),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: _strengthColor(context),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

// =========================
// ENUM
// =========================

enum PasswordStrength { none, weak, medium, strong }
