import 'package:flutter/material.dart';
import '../core/api_client.dart';
import '../core/constants.dart';
import '../core/l10n.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../services/client_api_service.dart';
import '../widgets/common.dart';
import '../widgets/lang_menu.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Future<void> _edit(BuildContext context, UserModel u) async {
    final name = TextEditingController(text: u.name), phone = TextEditingController(text: u.phone);
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(t('edit_profile')),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: name, decoration: InputDecoration(labelText: t('full_name'))),
          const SizedBox(height: 12),
          TextField(controller: phone, keyboardType: TextInputType.phone, decoration: InputDecoration(labelText: t('phone'))),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(t('cancel'))),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: Text(t('save'))),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await ClientApi().updateMe(name: name.text.trim(), phone: phone.text.trim());
      await Session.load();
      if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t('saved'))));
    } on ApiException catch (e) {
      if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  Future<void> _logout(BuildContext context) async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(t('logout_q')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(t('cancel'))),
          TextButton(onPressed: () => Navigator.pop(context, true), child: Text(t('logout'), style: const TextStyle(color: kRed))),
        ],
      ),
    );
    if (yes != true) return;
    Session.clear();
    await AuthService().signOut();
  }

  @override
  Widget build(BuildContext context) => PageBody(
        maxWidth: 700,
        child: ValueListenableBuilder<UserModel?>(
          valueListenable: Session.user,
          builder: (_, u, __) => ListView(padding: const EdgeInsets.all(16), children: [
            PageTitle(title: t('profile'), subtitle: ''),
            const SizedBox(height: 16),
            if (u == null)
              const Padding(padding: EdgeInsets.all(40), child: Center(child: CircularProgressIndicator()))
            else ...[
              SoftCard(
                child: Column(children: [
                  InitialAvatar(u.name, size: 72),
                  const SizedBox(height: 12),
                  Text(u.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: kInk)),
                  const SizedBox(height: 4),
                  Text(u.email, style: const TextStyle(color: kMuted)),
                  const SizedBox(height: 14),
                  Row(children: [
                    const IconTile(Icons.phone_rounded, color: kTeal, size: 38),
                    const SizedBox(width: 12),
                    Expanded(child: Text(u.phone.isEmpty ? '-' : u.phone, style: const TextStyle(fontWeight: FontWeight.w700, color: kInk))),
                  ]),
                  const SizedBox(height: 10),
                  Row(children: [
                    const IconTile(Icons.receipt_long_rounded, color: kBlue, size: 38),
                    const SizedBox(width: 12),
                    Expanded(child: Text(t('orders_made'), style: const TextStyle(color: kMuted))),
                    Text('${u.ordersCount}', style: const TextStyle(fontWeight: FontWeight.w800, color: kInk, fontSize: 16)),
                  ]),
                ]),
              ),
              const SizedBox(height: 12),
              SoftCard(
                onTap: () => _edit(context, u),
                child: Row(children: [
                  const IconTile(Icons.edit_rounded, color: kOrange, size: 38),
                  const SizedBox(width: 12),
                  Expanded(child: Text(t('edit_profile'), style: const TextStyle(fontWeight: FontWeight.w700, color: kInk))),
                  Icon(L10n.rtl ? Icons.chevron_left_rounded : Icons.chevron_right_rounded, color: kMuted),
                ]),
              ),
              const SizedBox(height: 12),
              SoftCard(
                child: Row(children: [
                  const IconTile(Icons.language_rounded, color: kBlue, size: 38),
                  const SizedBox(width: 12),
                  Expanded(child: Text(t('language'), style: const TextStyle(fontWeight: FontWeight.w700, color: kInk))),
                  const LangMenu(),
                ]),
              ),
              const SizedBox(height: 12),
              SoftCard(
                onTap: () => _logout(context),
                child: Row(children: [
                  const IconTile(Icons.logout_rounded, color: kRed, size: 38),
                  const SizedBox(width: 12),
                  Expanded(child: Text(t('logout'), style: const TextStyle(fontWeight: FontWeight.w700, color: kRed))),
                ]),
              ),
            ],
          ]),
        ),
      );
}
