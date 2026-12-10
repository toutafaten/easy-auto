import 'package:flutter/material.dart';
import '../core/api_client.dart';
import '../core/constants.dart';
import '../core/l10n.dart';
import '../services/client_api_service.dart';

/// Feuille « Laisser un avis ». Retourne true si l'avis a été envoyé.
Future<bool> showReviewSheet(BuildContext context, {String? orderId}) async {
  final ok = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
    builder: (_) => _ReviewSheet(orderId: orderId),
  );
  return ok == true;
}

class _ReviewSheet extends StatefulWidget {
  final String? orderId;
  const _ReviewSheet({this.orderId});
  @override
  State<_ReviewSheet> createState() => _ReviewSheetState();
}

class _ReviewSheetState extends State<_ReviewSheet> {
  int stars = 5;
  final comment = TextEditingController();
  bool loading = false;
  String? error;

  Future<void> send() async {
    setState(() { loading = true; error = null; });
    try {
      await ClientApi().addReview(stars: stars, comment: comment.text.trim(), orderId: widget.orderId);
      if (mounted) Navigator.pop(context, true);
    } on ApiException catch (e) {
      setState(() { error = e.message; loading = false; });
    }
  }

  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsets.fromLTRB(22, 22, 22, 22 + MediaQuery.of(context).viewInsets.bottom),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(t('leave_review'), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: kInk)),
          const SizedBox(height: 14),
          Text(t('your_rating'), style: const TextStyle(color: kMuted, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Row(children: [
            for (var i = 1; i <= 5; i++)
              IconButton(
                padding: EdgeInsets.zero,
                iconSize: 38,
                onPressed: () => setState(() => stars = i),
                icon: Icon(i <= stars ? Icons.star_rounded : Icons.star_outline_rounded, color: i <= stars ? kYellow : kLine),
              ),
          ]),
          const SizedBox(height: 10),
          TextField(controller: comment, maxLines: 3, decoration: InputDecoration(labelText: t('your_comment'))),
          if (error != null) Padding(padding: const EdgeInsets.only(top: 10), child: Text(error!, style: const TextStyle(color: kRed))),
          const SizedBox(height: 18),
          FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: kYellow, foregroundColor: kNavy, minimumSize: const Size.fromHeight(52)),
            onPressed: loading ? null : send,
            icon: loading ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(strokeWidth: 2, color: kNavy)) : const Icon(Icons.send_rounded),
            label: Text(t('send')),
          ),
        ]),
      );
}
