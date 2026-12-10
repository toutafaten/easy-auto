import 'package:flutter/material.dart';
import '../core/api_client.dart';
import '../core/constants.dart';
import '../core/l10n.dart';
import '../services/auth_service.dart';
import '../widgets/lang_menu.dart';
import '../widgets/logo.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final name = TextEditingController(), phone = TextEditingController(), email = TextEditingController();
  final pass = TextEditingController(), pass2 = TextEditingController();
  String? error;
  bool loading = false, hide = true;

  Future<void> submit() async {
    if ([name, phone, email, pass].any((c) => c.text.trim().isEmpty)) return setState(() => error = t('fill_all'));
    if (pass.text.length < 6) return setState(() => error = t('pass_short'));
    if (pass.text != pass2.text) return setState(() => error = t('pass_mismatch'));
    setState(() { loading = true; error = null; });
    try {
      await AuthService().register(name: name.text.trim(), phone: phone.text.trim(), email: email.text.trim(), pass: pass.text);
      // AuthGate affiche l'accueil : on referme cette page.
      if (mounted) Navigator.of(context).popUntil((r) => r.isFirst);
    } on ApiException catch (e) {
      setState(() => error = e.message);
    }
    if (mounted) setState(() => loading = false);
  }

  Widget _field(TextEditingController c, String label, IconData icon, {TextInputType? type, bool secret = false, bool last = false}) => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: TextField(
          controller: c,
          keyboardType: type,
          obscureText: secret && hide,
          onSubmitted: last ? (_) => submit() : null,
          decoration: InputDecoration(
            labelText: label,
            prefixIcon: Icon(icon),
            suffixIcon: secret && c == pass
                ? IconButton(icon: Icon(hide ? Icons.visibility_off_rounded : Icons.visibility_rounded), onPressed: () => setState(() => hide = !hide))
                : null,
          ),
        ),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [kNavy, kBlueDark, kBlue], begin: Alignment.topLeft, end: Alignment.bottomRight),
          ),
          child: Stack(children: [
            Positioned(right: -80, top: -80, child: CircleAvatar(radius: 160, backgroundColor: kYellow.withOpacity(.16))),
            PositionedDirectional(start: 8, top: 8, child: SafeArea(child: BackButton(color: Colors.white, onPressed: () => Navigator.pop(context)))),
            PositionedDirectional(end: 16, top: 16, child: const SafeArea(child: LangMenu(dark: true))),
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    EasyAutoLogo(size: 52, tagline: t('tagline')),
                    const SizedBox(height: 22),
                    Container(
                      padding: const EdgeInsets.all(26),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: const [BoxShadow(color: Color(0x55000000), blurRadius: 36, offset: Offset(0, 16))],
                      ),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(t('create_account'), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: kInk)),
                        const SizedBox(height: 4),
                        Text(t('register_sub'), style: const TextStyle(color: kMuted)),
                        const SizedBox(height: 20),
                        _field(name, t('full_name'), Icons.person_rounded),
                        _field(phone, t('phone'), Icons.phone_rounded, type: TextInputType.phone),
                        _field(email, t('email'), Icons.alternate_email_rounded, type: TextInputType.emailAddress),
                        _field(pass, t('password'), Icons.lock_rounded, secret: true),
                        _field(pass2, t('confirm_pass'), Icons.lock_outline_rounded, secret: true, last: true),
                        if (error != null)
                          Container(
                            margin: const EdgeInsets.only(bottom: 14),
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(color: Colors.red.withOpacity(.08), borderRadius: BorderRadius.circular(10)),
                            child: Row(children: [
                              const Icon(Icons.error_outline, color: Colors.red, size: 18),
                              const SizedBox(width: 8),
                              Expanded(child: Text(error!, style: const TextStyle(color: Colors.red, fontSize: 13))),
                            ]),
                          ),
                        FilledButton.icon(
                          style: FilledButton.styleFrom(backgroundColor: kYellow, foregroundColor: kNavy, minimumSize: const Size.fromHeight(52)),
                          onPressed: loading ? null : submit,
                          icon: loading
                              ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(strokeWidth: 2, color: kNavy))
                              : const Icon(Icons.person_add_alt_1_rounded),
                          label: Text(t('create_account'), style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                        ),
                        const SizedBox(height: 10),
                        Center(
                          child: Wrap(crossAxisAlignment: WrapCrossAlignment.center, children: [
                            Text(t('have_account'), style: const TextStyle(color: kMuted)),
                            TextButton(onPressed: () => Navigator.pop(context), child: Text(t('login'), style: const TextStyle(fontWeight: FontWeight.w800))),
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
