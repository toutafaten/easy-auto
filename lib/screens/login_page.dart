import 'package:flutter/material.dart';
import '../core/api_client.dart';
import '../core/constants.dart';
import '../services/auth_service.dart';
import '../widgets/lang_menu.dart';
import '../widgets/logo.dart';
import 'register_page.dart';
import '../core/l10n.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final email = TextEditingController(), pass = TextEditingController();
  String? error;
  bool loading = false, hide = true;

  Future<void> login() async {
    setState(() { loading = true; error = null; });
    try {
      await AuthService().signIn(email.text.trim(), pass.text);
    } on ApiException catch (e) {
      setState(() => error = e.message);
    }
    if (mounted) setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [kNavy, kBlueDark, kBlue], begin: Alignment.topLeft, end: Alignment.bottomRight),
          ),
          child: Stack(children: [
            // Photo réelle en fond, assombrie pour garder le formulaire lisible
            Positioned.fill(
              child: Image.asset('assets/images/login_bg.jpg', fit: BoxFit.cover, errorBuilder: (_, __, ___) => const SizedBox.shrink()),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [kNavy.withOpacity(.88), kBlueDark.withOpacity(.78), kNavy.withOpacity(.92)],
                  ),
                ),
              ),
            ),
            Positioned(right: -80, top: -80, child: CircleAvatar(radius: 160, backgroundColor: kYellow.withOpacity(.16))),
            Positioned(right: 60, bottom: 70, child: CircleAvatar(radius: 26, backgroundColor: kYellow.withOpacity(.25))),
            Positioned(left: -60, bottom: -90, child: CircleAvatar(radius: 150, backgroundColor: Colors.white.withOpacity(.06))),
            PositionedDirectional(end: 16, top: 16, child: SafeArea(child: const LangMenu(dark: true))),
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    EasyAutoLogo(size: 60, tagline: t('tagline')),
                    const SizedBox(height: 28),
                    Container(
                      padding: const EdgeInsets.all(28),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: const [BoxShadow(color: Color(0x55000000), blurRadius: 36, offset: Offset(0, 16))],
                      ),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(t('welcome'), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: kInk)),
                        const SizedBox(height: 4),
                        Text(t('login_sub_u'), style: const TextStyle(color: kMuted)),
                        const SizedBox(height: 22),
                        TextField(
                          controller: email,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(labelText: t('email'), prefixIcon: const Icon(Icons.alternate_email_rounded)),
                        ),
                        const SizedBox(height: 14),
                        TextField(
                          controller: pass,
                          obscureText: hide,
                          onSubmitted: (_) => login(),
                          decoration: InputDecoration(
                            labelText: t('password'),
                            prefixIcon: const Icon(Icons.lock_rounded),
                            suffixIcon: IconButton(icon: Icon(hide ? Icons.visibility_off_rounded : Icons.visibility_rounded), onPressed: () => setState(() => hide = !hide)),
                          ),
                        ),
                        if (error != null)
                          Container(
                            margin: const EdgeInsets.only(top: 14),
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(color: Colors.red.withOpacity(.08), borderRadius: BorderRadius.circular(10)),
                            child: Row(children: [
                              const Icon(Icons.error_outline, color: Colors.red, size: 18),
                              const SizedBox(width: 8),
                              Expanded(child: Text(error!, style: const TextStyle(color: Colors.red, fontSize: 13))),
                            ]),
                          ),
                        const SizedBox(height: 22),
                        FilledButton.icon(
                          style: FilledButton.styleFrom(
                            backgroundColor: kYellow,
                            foregroundColor: kNavy,
                            minimumSize: const Size.fromHeight(52),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          ),
                          onPressed: loading ? null : login,
                          icon: loading
                              ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(strokeWidth: 2, color: kNavy))
                              : const Icon(Icons.login),
                          label: Text(t('login'), style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                        ),
                        const SizedBox(height: 10),
                        Center(
                          child: Wrap(crossAxisAlignment: WrapCrossAlignment.center, children: [
                            Text(t('no_account'), style: const TextStyle(color: kMuted)),
                            TextButton(
                              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterPage())),
                              child: Text(t('create_account'), style: const TextStyle(fontWeight: FontWeight.w800)),
                            ),
                          ]),
                        ),
                      ]),
                    ),
                  ]),
                ),
              ),
            ),
          ]),
        ),
      );
}
