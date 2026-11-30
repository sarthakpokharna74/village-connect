import 'package:flutter/material.dart';
import 'package:gram_connect/core/localization/app_localizations.dart';
import 'package:gram_connect/core/theme/app_sizes.dart';
import 'package:gram_connect/core/state/global_state.dart';
import 'package:gram_connect/core/navigation/app_router.dart';
import 'package:gram_connect/core/services/otp_service.dart';
import 'package:gram_connect/core/services/otp_gateway_dialog.dart';
import 'package:gram_connect/features/auth/data/repositories/auth_repository.dart';

/// Villager Login Screen for GramConnect.
/// Provides both secure PIN password authentication and instant SMS OTP login.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _otpController = TextEditingController();

  bool _isLoading = false;
  bool _isSendingOtp = false;
  bool _isOtpMode = false;
  bool _obscurePin = true;
  bool _otpSent = false;
  OtpResult? _lastOtpResult;

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin(GramConnectStateProvider state) async {
    if (!_formKey.currentState!.validate() || _isLoading) return;

    setState(() => _isLoading = true);

    final result = await LocalAuthRepository().login(
      phoneNumber: _phoneController.text.trim(),
      pin: _passwordController.text.trim(),
    );

    if (!mounted) return;
    setState(() => _isLoading = false);

    final theme = Theme.of(context);

    if (result.isSuccess && result.user != null) {
      if (state.updateUserSession != null) {
        state.updateUserSession!(result.user, true);
      } else {
        state.updateLoginState(true);
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${context.translate('welcome_back')}, ${result.user!.fullName}!',
          ),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );
      Navigator.of(context).pop(true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result.errorMessage ?? context.translate('field_required'),
          ),
          backgroundColor: theme.colorScheme.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _handleSendOtp() async {
    final phone = _phoneController.text.trim();
    if (phone.length != 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.translate('phone_error')),
          backgroundColor: Theme.of(context).colorScheme.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    setState(() => _isSendingOtp = true);
    final res = await OtpService().sendOtp(phone);
    if (!mounted) return;
    setState(() {
      _isSendingOtp = false;
      _otpSent = true;
      _lastOtpResult = res;
      _otpController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(res.message ?? context.translate('otp_sent_success')),
        backgroundColor: res.isSuccess
            ? Colors.green
            : Theme.of(context).colorScheme.error,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 4),
      ),
    );
  }

  Future<void> _handleOtpLogin(GramConnectStateProvider state) async {
    if (!_formKey.currentState!.validate() || _isLoading) return;

    final phone = _phoneController.text.trim();
    final otp = _otpController.text.trim();

    if (otp.length < 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.translate('enter_otp_hint')),
          backgroundColor: Theme.of(context).colorScheme.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    final result = await LocalAuthRepository().loginWithOtp(
      phoneNumber: phone,
      otp: otp,
    );

    if (!mounted) return;
    setState(() => _isLoading = false);

    final theme = Theme.of(context);

    if (result.isSuccess && result.user != null) {
      if (state.updateUserSession != null) {
        state.updateUserSession!(result.user, true);
      } else {
        state.updateLoginState(true);
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${context.translate('welcome_back')}, ${result.user!.fullName}!',
          ),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );
      Navigator.of(context).pop(true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result.errorMessage ?? 'OTP verification failed'),
          backgroundColor: theme.colorScheme.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _fillAccount(String phone, String pin) {
    setState(() {
      _phoneController.text = phone;
      if (!_isOtpMode) {
        _passwordController.text = pin;
      }
      _otpController.clear();
      _otpSent = false;
      _lastOtpResult = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final state = GramConnectStateProvider.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(context.translate('login_title')),
        backgroundColor: isDark
            ? theme.colorScheme.surface
            : theme.colorScheme.primary,
        foregroundColor: isDark
            ? theme.colorScheme.onSurface
            : theme.colorScheme.onPrimary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(false),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: context.translate('sms_gateway_config'),
            onPressed: () => OtpGatewaySettingsDialog.show(context),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSizes.space24),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Circular Brand Logo Stub
                  Center(
                    child: Container(
                      padding: const EdgeInsets.all(AppSizes.space16),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _isOtpMode
                            ? Icons.sms_outlined
                            : Icons.lock_person_rounded,
                        size: 56,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSizes.space16),

                  // Welcoming text headers
                  Text(
                    context.translate('welcome_back'),
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSizes.space8),
                  Text(
                    context.translate('login_subtitle'),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSizes.space20),

                  // Authentication Method Switcher (PIN vs SMS OTP)
                  Center(
                    child: SegmentedButton<bool>(
                      segments: [
                        ButtonSegment<bool>(
                          value: false,
                          icon: const Icon(Icons.pin_outlined),
                          label: Text(context.translate('login_with_pin')),
                        ),
                        ButtonSegment<bool>(
                          value: true,
                          icon: const Icon(Icons.sms_outlined),
                          label: Text(context.translate('login_with_otp')),
                        ),
                      ],
                      selected: {_isOtpMode},
                      onSelectionChanged: (newSelection) {
                        setState(() {
                          _isOtpMode = newSelection.first;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: AppSizes.space20),

                  // Quick-fill test accounts
                  Container(
                    padding: const EdgeInsets.all(AppSizes.space12),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(AppSizes.radiusMD),
                      border: Border.all(
                        color: theme.colorScheme.outline.withValues(
                          alpha: 0.15,
                        ),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Quick-Fill Verified Accounts (Dhawalpuri):',
                          style: theme.textTheme.labelSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: AppSizes.space8),
                        Wrap(
                          spacing: AppSizes.space8,
                          runSpacing: AppSizes.space8,
                          children: [
                            ActionChip(
                              avatar: const Icon(Icons.person, size: 16),
                              label: const Text('Sunita Patil (Villager)'),
                              onPressed: () =>
                                  _fillAccount('9876543210', '1234'),
                            ),
                            ActionChip(
                              avatar: const Icon(
                                Icons.account_balance,
                                size: 16,
                              ),
                              label: const Text('Ramesh Thube (Sarpanch)'),
                              onPressed: () =>
                                  _fillAccount('9422012345', '1234'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSizes.space20),

                  // Phone Input Field
                  TextFormField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      labelText: context.translate('phone_label'),
                      hintText: context.translate('phone_hint'),
                      prefixIcon: const Icon(Icons.phone_rounded),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return context.translate('field_required');
                      }
                      if (value.trim().length != 10) {
                        return context.translate('phone_error');
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: AppSizes.space16),

                  // Branch UI: PIN Mode vs Instant SMS OTP Mode
                  if (!_isOtpMode) ...[
                    // Password PIN Input Field with visibility toggle
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _obscurePin,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: context.translate('password_label'),
                        hintText: context.translate('password_hint'),
                        prefixIcon: const Icon(Icons.pin_rounded),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePin
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                          ),
                          tooltip: _obscurePin
                              ? context.translate('show_pin')
                              : context.translate('hide_pin'),
                          onPressed: () =>
                              setState(() => _obscurePin = !_obscurePin),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            AppSizes.radiusMD,
                          ),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return context.translate('field_required');
                        }
                        if (value.trim().length < 4) {
                          return context.translate('pass_error');
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: AppSizes.space24),

                    // Sign In Action Button (PIN)
                    ElevatedButton(
                      onPressed: _isLoading ? null : () => _handleLogin(state),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.colorScheme.primary,
                        foregroundColor: theme.colorScheme.onPrimary,
                        minimumSize: const Size(
                          double.infinity,
                          AppSizes.touchTargetMin,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            AppSizes.radiusMD,
                          ),
                        ),
                      ),
                      child: _isLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              context.translate('login_btn'),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ] else ...[
                    // SMS OTP Trigger Row & Info
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            _otpSent
                                ? 'OTP code sent to mobile number.'
                                : 'Receive a 4-digit code on your mobile via SMS.',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSizes.space8),
                        OutlinedButton.icon(
                          onPressed: _isSendingOtp ? null : _handleSendOtp,
                          icon: _isSendingOtp
                              ? const SizedBox(
                                  width: 14,
                                  height: 14,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : Icon(
                                  _otpSent
                                      ? Icons.refresh_rounded
                                      : Icons.send_rounded,
                                  size: 16,
                                ),
                          label: Text(
                            _otpSent
                                ? context.translate('resend_otp_btn')
                                : context.translate('send_otp_btn'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSizes.space12),

                    // SMS Delivery Confirmation (Code is sent to mobile and NEVER revealed on screen)
                    if (_lastOtpResult != null) ...[
                      Container(
                        padding: const EdgeInsets.all(AppSizes.space12),
                        decoration: BoxDecoration(
                          color: Colors.green.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(
                            AppSizes.radiusMD,
                          ),
                          border: Border.all(
                            color: Colors.green.withValues(alpha: 0.35),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.mark_email_read_outlined,
                              size: 22,
                              color: Colors.green[700],
                            ),
                            const SizedBox(width: AppSizes.space12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'OTP Dispatched to +91 ${_phoneController.text.trim()}',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green[900],
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'A 4-digit verification code has been triggered to your mobile number via SMS. Please check your SMS inbox.',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.green[800],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.open_in_new_rounded,
                                size: 18,
                              ),
                              tooltip: 'Open SMS Messages',
                              color: Colors.green[800],
                              onPressed: () => OtpService().openSmsApp(
                                _phoneController.text.trim(),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSizes.space16),
                    ],

                    // 4-Digit OTP Input Field (Empty by default, user enters code from their SMS)
                    TextFormField(
                      controller: _otpController,
                      keyboardType: TextInputType.number,
                      maxLength: 4,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 22,
                        letterSpacing: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      decoration: InputDecoration(
                        labelText: context.translate('enter_otp_label'),
                        hintText: '• • • •',
                        counterText: '',
                        prefixIcon: const Icon(Icons.sms_outlined),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            AppSizes.radiusMD,
                          ),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return context.translate('field_required');
                        }
                        if (value.trim().length < 4) {
                          return context.translate('enter_otp_hint');
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: AppSizes.space24),

                    // Verify & Sign In Action Button (OTP)
                    ElevatedButton(
                      onPressed: _isLoading
                          ? null
                          : () => _handleOtpLogin(state),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.colorScheme.primary,
                        foregroundColor: theme.colorScheme.onPrimary,
                        minimumSize: const Size(
                          double.infinity,
                          AppSizes.touchTargetMin,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            AppSizes.radiusMD,
                          ),
                        ),
                      ),
                      child: _isLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              context.translate('otp_login_btn'),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ],
                  const SizedBox(height: AppSizes.space16),

                  // Recovery and Registration links
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pushNamed(AppRouter.forgotPassword);
                    },
                    child: Text(
                      context.translate('forgot_link'),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: AppSizes.space8),
                  TextButton(
                    onPressed: () {
                      Navigator.of(
                        context,
                      ).pushReplacementNamed(AppRouter.register);
                    },
                    child: Text(
                      context.translate('register_link'),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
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
