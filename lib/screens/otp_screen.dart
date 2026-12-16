import 'package:material_ui/material_ui.dart';

import '../data/clinic_backend.dart';
import '../state/clinic_store.dart';
import '../theme/app_theme.dart';
import '../widgets/primary_button.dart';
import '../widgets/responsive_center.dart';

// Verifies the patient's phone with the one-time password the backend sent.
// Pops `true` once verified.
class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key, required this.phone, required this.challenge});

  final String phone;
  final OtpChallenge challenge;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final _otpController = TextEditingController();
  bool _isVerifying = false;
  String? _error;

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    final otp = _otpController.text.trim();
    if (!RegExp(r'^\d{4,8}$').hasMatch(otp)) {
      setState(() => _error = 'Enter the code from the SMS');
      return;
    }
    setState(() {
      _isVerifying = true;
      _error = null;
    });
    try {
      await ClinicScope.of(context).verifyOtp(widget.phone, otp);
      if (mounted) {
        Navigator.of(context).pop(true);
      }
    } on ClinicApiException catch (e) {
      if (mounted) {
        setState(() {
          _isVerifying = false;
          _error = e.message;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final devCode = widget.challenge.devCode;
    return Scaffold(
      appBar: AppBar(title: const Text('Verify phone')),
      body: SafeArea(
        top: false,
        child: ResponsiveCenter(
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              Text('Enter the code', style: textTheme.headlineSmall),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'We sent a one-time code to ${widget.phone}.',
                style: textTheme.bodyMedium,
              ),
              if (devCode != null) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Local backend: use $devCode',
                  style: textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.lg),
              TextField(
                controller: _otpController,
                autofocus: true,
                keyboardType: TextInputType.number,
                maxLength: 8,
                decoration: InputDecoration(
                  labelText: 'One-time code',
                  prefixIcon: const Icon(Icons.sms_outlined),
                  errorText: _error,
                  counterText: '',
                ),
                onSubmitted: (_) => _verify(),
              ),
              const SizedBox(height: AppSpacing.lg),
              PrimaryButton(
                label: 'Verify & Continue',
                icon: Icons.verified_user_outlined,
                isLoading: _isVerifying,
                onPressed: _verify,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
