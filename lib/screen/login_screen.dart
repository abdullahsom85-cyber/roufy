import 'dart:math';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'home_screen.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isLoading = false;
  bool obscurePassword = true;
  String errorMessage = '';

  late AnimationController _waveController;
  late AnimationController _floatController;
  late Animation<double> _floatAnim;

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _floatAnim = Tween<double>(begin: -6, end: 6).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    _waveController.dispose();
    _floatController.dispose();
    super.dispose();
  }

  // ─── تسجيل الدخول ────────────────────────────────────────
  Future<void> login() async {
    if (emailController.text.trim().isEmpty ||
        passwordController.text.trim().isEmpty) {
      setState(() => errorMessage = 'من فضلك أدخل الإيميل وكلمة المرور');
      return;
    }
    setState(() {
      isLoading = true;
      errorMessage = '';
    });
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    } on FirebaseAuthException catch (e) {
      setState(() {
        switch (e.code) {
          case 'user-not-found':
            errorMessage = 'الإيميل غير موجود';
            break;
          case 'wrong-password':
            errorMessage = 'كلمة المرور غير صحيحة';
            break;
          case 'invalid-email':
            errorMessage = 'صيغة الإيميل غير صحيحة';
            break;
          case 'user-disabled':
            errorMessage = 'هذا الحساب معطل';
            break;
          default:
            errorMessage = 'البريد الإلكتروني أو كلمة المرور غير صحيحة';
        }
      });
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  // ─── نسيت كلمة السر ──────────────────────────────────────
  void showForgotPassword() {
    final resetEmailController = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => _StyledDialog(
        title: 'استعادة كلمة المرور',
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'أدخل بريدك الإلكتروني وسنرسل لك رابط إعادة التعيين',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: Color(0xFF9E8A7A)),
            ),
            const SizedBox(height: 16),
            _OPTTextField(
              controller: resetEmailController,
              hint: 'البريد الإلكتروني',
              icon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              isLtr: true,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('إلغاء',
                style: TextStyle(color: Color(0xFF9E8A7A))),
          ),
          _OPTButton(
            label: 'إرسال',
            onTap: () async {
              final email = resetEmailController.text.trim();
              if (email.isEmpty) return;
              try {
                await FirebaseAuth.instance
                    .sendPasswordResetEmail(email: email);
                if (!ctx.mounted) return;
                Navigator.pop(ctx);
                _showSnack('✅ تم إرسال رابط الاستعادة على بريدك', true);
              } on FirebaseAuthException {
                Navigator.pop(ctx);
                _showSnack('❌ البريد الإلكتروني غير موجود', false);
              }
            },
          ),
        ],
      ),
    );
  }

  // ─── إنشاء حساب ──────────────────────────────────────────
  void showRegister() {
    final regEmailController = TextEditingController();
    final regPasswordController = TextEditingController();
    final regConfirmController = TextEditingController();
    final regNameController = TextEditingController();
    bool regLoading = false;
    bool regObscure = true;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setD) => _StyledDialog(
          title: 'إنشاء حساب جديد',
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _OPTTextField(
                  controller: regNameController,
                  hint: 'الاسم الكامل',
                  icon: Icons.person_outline,
                ),
                const SizedBox(height: 12),
                _OPTTextField(
                  controller: regEmailController,
                  hint: 'البريد الإلكتروني',
                  icon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  isLtr: true,
                ),
                const SizedBox(height: 12),
                _OPTTextField(
                  controller: regPasswordController,
                  hint: 'كلمة المرور',
                  icon: Icons.lock_outline,
                  obscure: regObscure,
                  suffixIcon: IconButton(
                    icon: Icon(
                      regObscure ? Icons.visibility_off : Icons.visibility,
                      color: const Color(0xFF8B6347),
                    ),
                    onPressed: () => setD(() => regObscure = !regObscure),
                  ),
                ),
                const SizedBox(height: 12),
                _OPTTextField(
                  controller: regConfirmController,
                  hint: 'تأكيد كلمة المرور',
                  icon: Icons.lock_outline,
                  obscure: regObscure,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('إلغاء',
                  style: TextStyle(color: Color(0xFF9E8A7A))),
            ),
            _OPTButton(
              label: regLoading ? '' : 'إنشاء حساب',
              loading: regLoading,
              onTap: () async {
                if (regEmailController.text.trim().isEmpty ||
                    regPasswordController.text.trim().isEmpty ||
                    regNameController.text.trim().isEmpty) {
                  _showSnack('من فضلك أكمل جميع الحقول', false);
                  return;
                }
                if (regPasswordController.text != regConfirmController.text) {
                  _showSnack('❌ كلمة المرور غير متطابقة', false);
                  return;
                }
                setD(() => regLoading = true);
                try {
                  final cred = await FirebaseAuth.instance
                      .createUserWithEmailAndPassword(
                    email: regEmailController.text.trim(),
                    password: regPasswordController.text.trim(),
                  );
                  await cred.user
                      ?.updateDisplayName(regNameController.text.trim());
                  if (!ctx.mounted) return;
                  Navigator.pop(ctx);
                  _showSnack('✅ تم إنشاء الحساب بنجاح', true);
                } on FirebaseAuthException catch (e) {
                  String msg = 'حدث خطأ أثناء إنشاء الحساب';
                  if (e.code == 'email-already-in-use') {
                    msg = 'هذا البريد الإلكتروني مستخدم بالفعل';
                  } else if (e.code == 'weak-password') {
                    msg = 'كلمة المرور ضعيفة جداً (6 أحرف على الأقل)';
                  }
                  if (!ctx.mounted) return;
                  Navigator.pop(ctx);
                  _showSnack('❌ $msg', false);
                } finally {
                  if (ctx.mounted) setD(() => regLoading = false);
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showSnack(String msg, bool success) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor:
            success ? const Color(0xFF3B6B2F) : const Color(0xFFC0392B),
        behavior: SnackBarBehavior.floating,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  // ─── UI ──────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFF2C1810),
      body: Stack(
        children: [
          // ── Animated wavy background ──────────────────────
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _waveController,
              builder: (_, __) => CustomPaint(
                painter: _WavePainter(_waveController.value),
              ),
            ),
          ),

          // ── Coffee beans decoration ────────────────────────
          ..._buildBeans(size),

          // ── Main content ──────────────────────────────────
          SafeArea(
            child: SingleChildScrollView(
              padding:
                  const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
              child: Column(
                children: [
                  const SizedBox(height: 20),

                  // ── Floating cup logo ──────────────────────
                  AnimatedBuilder(
                    animation: _floatAnim,
                    builder: (_, child) => Transform.translate(
                      offset: Offset(0, _floatAnim.value),
                      child: child,
                    ),
                    child: Column(
                      children: [
                        // OPT bottle image
                        Container(
                          width: 160,
                          height: 200,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.4),
                                blurRadius: 32,
                                offset: const Offset(0, 12),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.asset('assets/opt1.jpeg',
                              
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          'opt coffee',
                          style: TextStyle(
                            color: Color(0xFFF5EFE6),
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 4,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          '• Specialty Coffee •',
                          style: TextStyle(
                            color: Color(0xFFD4A853),
                            fontSize: 12,
                            letterSpacing: 2,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 36),

                  // ── Login card ────────────────────────────
                  Container(
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5EFE6),
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.25),
                          blurRadius: 32,
                          offset: const Offset(0, 12),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header
                        const Text(
                          'مرحباً بك ☕',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2C1810),
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'سجّل دخولك للمتابعة',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF9E8A7A),
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Email
                        _OPTTextField(
                          controller: emailController,
                          hint: 'البريد الإلكتروني',
                          icon: Icons.email_outlined,
                          keyboardType: TextInputType.emailAddress,
                          isLtr: true,
                        ),
                        const SizedBox(height: 14),

                        // Password
                        _OPTTextField(
                          controller: passwordController,
                          hint: 'كلمة المرور',
                          icon: Icons.lock_outline,
                          obscure: obscurePassword,
                          suffixIcon: IconButton(
                            icon: Icon(
                              obscurePassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: const Color(0xFF8B6347),
                              size: 20,
                            ),
                            onPressed: () => setState(
                                () => obscurePassword = !obscurePassword),
                          ),
                        ),

                        // Forgot password
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: showForgotPassword,
                            child: const Text(
                              'نسيت كلمة المرور؟',
                              style: TextStyle(
                                color: Color(0xFF8B6347),
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),

                        // Error message
                        if (errorMessage.isNotEmpty)
                          Container(
                            margin: const EdgeInsets.only(bottom: 14),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 10),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFEBEB),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  color: const Color(0xFFFFCDD2)),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.error_outline,
                                    color: Color(0xFFC0392B), size: 18),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    errorMessage,
                                    style: const TextStyle(
                                        color: Color(0xFFC0392B),
                                        fontSize: 13),
                                  ),
                                ),
                              ],
                            ),
                          ),

                        // Login button
                        SizedBox(
                          width: double.infinity,
                          height: 54,
                          child: ElevatedButton(
                            onPressed: isLoading ? null : login,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF2C1810),
                              disabledBackgroundColor:
                                  const Color(0xFF5C3D2E),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              elevation: 0,
                            ),
                            child: isLoading
                                ? const SizedBox(
                                    width: 22,
                                    height: 22,
                                    child: CircularProgressIndicator(
                                      color: Color(0xFFD4A853),
                                      strokeWidth: 2.5,
                                    ),
                                  )
                                : const Text(
                                    'تسجيل الدخول',
                                    style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFFF5EFE6),
                                    ),
                                  ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Divider
                        Row(
                          children: [
                            Expanded(
                                child: Divider(
                                    color: const Color(0xFFE0D5C8))),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12),
                              child: Text('أو',
                                  style: TextStyle(
                                      color: Color(0xFF9E8A7A),
                                      fontSize: 13)),
                            ),
                            Expanded(
                                child: Divider(
                                    color: const Color(0xFFE0D5C8))),
                          ],
                        ),

                        const SizedBox(height: 20),

                        // Register link
                        Center(
                          child: GestureDetector(
                            onTap: showRegister,
                            child: RichText(
                              text: const TextSpan(
                                text: 'ليس لديك حساب؟ ',
                                style: TextStyle(
                                    color: Color(0xFF9E8A7A), fontSize: 14),
                                children: [
                                  TextSpan(
                                    text: 'إنشاء حساب جديد',
                                    style: TextStyle(
                                      color: Color(0xFF8B6347),
                                      fontWeight: FontWeight.bold,
                                      decoration: TextDecoration.underline,
                                      decorationColor: Color(0xFF8B6347),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // ── Tagline ────────────────────────────────
                  const Text(
                    'Every cup tells a story.',
                    style: TextStyle(
                      color: Color(0xFF8B6347),
                      fontSize: 13,
                      letterSpacing: 1,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Decorative coffee beans ────────────────────────────────
  List<Widget> _buildBeans(Size size) {
    final positions = [
      const Offset(20, 80),
      const Offset(340, 120),
      const Offset(50, 350),
      const Offset(310, 300),
      const Offset(15, 550),
      const Offset(350, 500),
    ];
    return positions
        .map((p) => Positioned(
              left: p.dx,
              top: p.dy,
              child: Opacity(
                opacity: 0.12,
                child: Transform.rotate(
                  angle: p.dx * 0.05,
                  child: const Icon(
                    Icons.coffee_rounded,
                    color: Color(0xFFD4A853),
                    size: 32,
                  ),
                ),
              ),
            ))
        .toList();
  }
}

// ════════════════════════════════════════════════════════════
//  Wave Painter
// ════════════════════════════════════════════════════════════
class _WavePainter extends CustomPainter {
  final double progress;
  _WavePainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint1 = Paint()..color = const Color(0xFF3D2010);
    final paint2 = Paint()..color = const Color(0xFF4A2A14);

    _drawWave(canvas, size, paint1, progress, 0.35, 60);
    _drawWave(canvas, size, paint2, progress, 0.28, 40,
        phaseOffset: 0.5);
  }

  void _drawWave(Canvas canvas, Size size, Paint paint, double progress,
      double heightRatio, double amplitude,
      {double phaseOffset = 0}) {
    final path = Path();
    final waveHeight = size.height * heightRatio;
    path.moveTo(0, size.height);

    for (double x = 0; x <= size.width; x++) {
      final y = waveHeight +
          sin((x / size.width * 2 * pi) +
                  (progress + phaseOffset) * 2 * pi) *
              amplitude;
      path.lineTo(x, y);
    }

    path.lineTo(size.width, size.height);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_WavePainter old) => old.progress != progress;
}

// ════════════════════════════════════════════════════════════
//  Reusable OPT TextField
// ════════════════════════════════════════════════════════════
class _OPTTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final TextInputType? keyboardType;
  final bool obscure;
  final bool isLtr;
  final Widget? suffixIcon;

  const _OPTTextField({
    required this.controller,
    required this.hint,
    required this.icon,
    this.keyboardType,
    this.obscure = false,
    this.isLtr = false,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboardType,
      textDirection: isLtr ? TextDirection.ltr : TextDirection.rtl,
      style: const TextStyle(color: Color(0xFF2C1810), fontSize: 15),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle:
            const TextStyle(color: Color(0xFFB0A090), fontSize: 14),
        prefixIcon: Icon(icon, color: const Color(0xFF8B6347), size: 20),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: Colors.white,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE8DDD0)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE8DDD0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide:
              const BorderSide(color: Color(0xFF8B6347), width: 1.5),
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
//  Reusable OPT Button (for dialogs)
// ════════════════════════════════════════════════════════════
class _OPTButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool loading;

  const _OPTButton({
    required this.label,
    required this.onTap,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: loading ? null : onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF2C1810),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        padding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      ),
      child: loading
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(
                  color: Colors.white, strokeWidth: 2),
            )
          : Text(label,
              style: const TextStyle(color: Colors.white, fontSize: 14)),
    );
  }
}

// ════════════════════════════════════════════════════════════
//  Styled Dialog
// ════════════════════════════════════════════════════════════
class _StyledDialog extends StatelessWidget {
  final String title;
  final Widget content;
  final List<Widget> actions;

  const _StyledDialog({
    required this.title,
    required this.content,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFFF5EFE6),
      shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(
        title,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Color(0xFF2C1810),
          fontSize: 18,
        ),
      ),
      content: content,
      actions: actions,
    );
  }
}
