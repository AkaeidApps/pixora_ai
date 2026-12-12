import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app.dart';
import '../../core/theme/pixora_theme.dart';
import '../../core/widgets/brand_mark.dart';
import '../navigation/app_controller.dart';
import 'auth_service.dart';

class SignInView extends StatefulWidget {
  const SignInView({super.key});
  @override
  State<SignInView> createState() => _SignInViewState();
}

class _SignInViewState extends State<SignInView> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _busy = false;
  bool _showPassword = false;

  Future<void> _signIn() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _busy = true);
    final ok = await Get.find<AuthService>().signIn(
      _email.text,
      _password.text,
    );
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok) {
      Get.offAllNamed(AppRoutes.home);
    } else {
      _showError();
    }
  }

  Future<void> _google() async {
    setState(() => _busy = true);
    final ok = await Get.find<AuthService>().signInWithGoogle();
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok) {
      Get.offAllNamed(AppRoutes.home);
    } else {
      _showError();
    }
  }

  void _showError() => Get.snackbar(
    'Sign in unavailable',
    Get.find<AuthService>().lastError ?? 'Please try again.',
    snackPosition: SnackPosition.BOTTOM,
    margin: const EdgeInsets.all(16),
    backgroundColor: PixoraColors.ink,
    colorText: Colors.white,
  );

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _AuthFrame(
    child: Form(
      key: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Welcome back',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 7),
          const Text('Sign in to pick up right where you left off.'),
          const SizedBox(height: 26),
          const _FieldLabel('Email address'),
          TextFormField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            autofillHints: const [AutofillHints.email],
            decoration: const InputDecoration(
              hintText: 'you@example.com',
              prefixIcon: Icon(Icons.mail_outline_rounded),
            ),
            validator: (v) => v == null || !GetUtils.isEmail(v.trim())
                ? 'Enter a valid email address.'
                : null,
          ),
          const SizedBox(height: 17),
          Row(
            children: [
              const _FieldLabel('Password'),
              const Spacer(),
              TextButton(
                onPressed: () => Get.toNamed(AppRoutes.forgotPassword),
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: const Size(0, 0),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text('Forgot password?'),
              ),
            ],
          ),
          TextFormField(
            controller: _password,
            obscureText: !_showPassword,
            autofillHints: const [AutofillHints.password],
            decoration: InputDecoration(
              hintText: 'Enter your password',
              prefixIcon: const Icon(Icons.lock_outline_rounded),
              suffixIcon: IconButton(
                onPressed: () => setState(() => _showPassword = !_showPassword),
                icon: Icon(
                  _showPassword
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                ),
              ),
            ),
            validator: (v) =>
                v == null || v.isEmpty ? 'Enter your password.' : null,
          ),
          const SizedBox(height: 22),
          ElevatedButton(
            onPressed: _busy ? null : _signIn,
            child: _busy ? const _BusyLabel() : const Text('Sign in'),
          ),
          const SizedBox(height: 20),
          const _OrDivider(),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: _busy ? null : _google,
            icon: const Icon(Icons.g_mobiledata_rounded, size: 26),
            label: const Text('Continue with Google'),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(50),
              foregroundColor: PixoraColors.ink,
              side: const BorderSide(color: PixoraColors.border),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          ),
          const SizedBox(height: 22),
          Center(
            child: Wrap(
              alignment: WrapAlignment.center,
              children: [
                const Text('New to Pixora? '),
                GestureDetector(
                  onTap: () => Get.offNamed(AppRoutes.signUp),
                  child: const Text(
                    'Create an account',
                    style: TextStyle(
                      color: PixoraColors.purple,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const _ConfigHint(),
          TextButton(
            onPressed: () {
              Get.find<AuthService>().continueAsGuest();
              Get.find<AppController>().selectedTab.value = 0;
              Get.offAllNamed(AppRoutes.home);
            },
            child: const Text('Continue as guest'),
          ),
        ],
      ),
    ),
  );
}

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});
  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _busy = false;

  Future<void> _create() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _busy = true);
    final service = Get.find<AuthService>();
    final ok = await service.createAccount(
      _name.text,
      _email.text,
      _password.text,
    );
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok) {
      Get.offAllNamed(AppRoutes.home);
    } else {
      Get.snackbar(
        'Could not create account',
        service.lastError ?? 'Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _AuthFrame(
    child: Form(
      key: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Create your account',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 7),
          const Text('Save your projects and continue creating anywhere.'),
          const SizedBox(height: 26),
          const _FieldLabel('Your name'),
          TextFormField(
            controller: _name,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(
              hintText: 'Alex Morgan',
              prefixIcon: Icon(Icons.person_outline_rounded),
            ),
            validator: (v) =>
                v == null || v.trim().length < 2 ? 'Enter your name.' : null,
          ),
          const SizedBox(height: 16),
          const _FieldLabel('Email address'),
          TextFormField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              hintText: 'you@example.com',
              prefixIcon: Icon(Icons.mail_outline_rounded),
            ),
            validator: (v) => v == null || !GetUtils.isEmail(v.trim())
                ? 'Enter a valid email address.'
                : null,
          ),
          const SizedBox(height: 16),
          const _FieldLabel('Password'),
          TextFormField(
            controller: _password,
            obscureText: true,
            decoration: const InputDecoration(
              hintText: 'At least 6 characters',
              prefixIcon: Icon(Icons.lock_outline_rounded),
            ),
            validator: (v) =>
                v == null || v.length < 6 ? 'Use at least 6 characters.' : null,
          ),
          const SizedBox(height: 22),
          ElevatedButton(
            onPressed: _busy ? null : _create,
            child: _busy ? const _BusyLabel() : const Text('Create account'),
          ),
          const SizedBox(height: 14),
          const _ConfigHint(),
          const SizedBox(height: 12),
          Center(
            child: Wrap(
              alignment: WrapAlignment.center,
              children: [
                const Text('Already have an account? '),
                GestureDetector(
                  onTap: () => Get.offNamed(AppRoutes.signIn),
                  child: const Text(
                    'Sign in',
                    style: TextStyle(
                      color: PixoraColors.purple,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({super.key});
  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  final _email = TextEditingController();
  bool _busy = false;

  Future<void> _send() async {
    if (!GetUtils.isEmail(_email.text.trim())) {
      Get.snackbar(
        'Check your email',
        'Enter a valid email address.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    setState(() => _busy = true);
    final service = Get.find<AuthService>();
    final ok = await service.resetPassword(_email.text);
    if (!mounted) return;
    setState(() => _busy = false);
    Get.snackbar(
      ok ? 'Check your inbox' : 'Could not send reset link',
      ok
          ? 'If an account exists for that email, a reset link is on its way.'
          : service.lastError ?? 'Please try again.',
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
    );
  }

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _AuthFrame(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Reset your password',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 8),
        const Text(
          'We’ll email you a secure link to get back into your account.',
        ),
        const SizedBox(height: 24),
        const _FieldLabel('Email address'),
        TextField(
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(
            hintText: 'you@example.com',
            prefixIcon: Icon(Icons.mail_outline_rounded),
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: _busy ? null : _send,
          child: _busy ? const _BusyLabel() : const Text('Send reset link'),
        ),
        const SizedBox(height: 10),
        TextButton(onPressed: Get.back, child: const Text('Back to sign in')),
        const SizedBox(height: 12),
        const _ConfigHint(),
      ],
    ),
  );
}

class _AuthFrame extends StatelessWidget {
  const _AuthFrame({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth > 800;
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1120),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Row(
                  children: [
                    if (wide)
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(right: 60),
                          padding: const EdgeInsets.all(48),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [PixoraColors.purple, Color(0xFF967FF8)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(32),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const BrandMark(light: true),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(
                                    Icons.auto_awesome_rounded,
                                    color: Colors.white,
                                    size: 45,
                                  ),
                                  const SizedBox(height: 20),
                                  Text(
                                    'Create professional photos with AI.',
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineLarge
                                        ?.copyWith(color: Colors.white),
                                  ),
                                  const SizedBox(height: 13),
                                  const Text(
                                    'Your ideas, in a studio built for the way you create.',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 16,
                                      height: 1.5,
                                    ),
                                  ),
                                ],
                              ),
                              const Text(
                                'PIXORA AI  ·  CREATIVE STUDIO',
                                style: TextStyle(
                                  color: Colors.white60,
                                  fontSize: 10,
                                  letterSpacing: 1.6,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    Expanded(
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 440),
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: TextButton.icon(
                                    onPressed: () =>
                                        Get.offAllNamed(AppRoutes.onboarding),
                                    icon: const Icon(
                                      Icons.arrow_back_rounded,
                                      size: 18,
                                    ),
                                    label: const Text('Back'),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                const Center(child: BrandMark()),
                                const SizedBox(height: 30),
                                child,
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    ),
  );
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.label);
  final String label;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      label,
      style: const TextStyle(
        color: PixoraColors.ink,
        fontSize: 13,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

class _OrDivider extends StatelessWidget {
  const _OrDivider();
  @override
  Widget build(BuildContext context) => const Row(
    children: [
      Expanded(child: Divider(color: PixoraColors.border)),
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 12),
        child: Text('or', style: TextStyle(color: PixoraColors.muted)),
      ),
      Expanded(child: Divider(color: PixoraColors.border)),
    ],
  );
}

class _ConfigHint extends StatelessWidget {
  const _ConfigHint();
  @override
  Widget build(BuildContext context) {
    if (Get.find<AuthService>().isConfigured) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7E8),
        borderRadius: BorderRadius.circular(13),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline_rounded, color: Color(0xFFB7791F), size: 17),
          SizedBox(width: 9),
          Expanded(
            child: Text(
              'Firebase is not configured yet. Add your platform Firebase setup to enable account access.',
              style: TextStyle(
                color: Color(0xFF805B1E),
                fontSize: 12,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BusyLabel extends StatelessWidget {
  const _BusyLabel();
  @override
  Widget build(BuildContext context) => const SizedBox(
    width: 20,
    height: 20,
    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
  );
}
