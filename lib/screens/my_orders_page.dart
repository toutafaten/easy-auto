import 'package:flutter/material.dart';
import '../core/api_client.dart';
import '../core/constants.dart';
import '../core/l10n.dart';
import '../models/order_model.dart';
import '../services/client_api_service.dart';
import '../widgets/common.dart';
import '../widgets/review_sheet.dart';
import '../widgets/status_chip.dart';

class MyOrdersPage extends StatelessWidget {
  const MyOrdersPage({super.key});

  Future<void> _cancel(BuildContext context, OrderModel o) async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(t('cancel_q')),
        content: Text(t('cancel_msg')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(t('no'))),
          TextButton(onPressed: () => Navigator.pop(context, true), child: Text(t('yes'), style: const TextStyle(color: kRed))),
        ],
      ),
    );
    if (yes != true) return;
    try {
      await ClientApi().cancelOrder(o.id);
    } on ApiException catch (e) {
      if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  Future<void> _review(BuildContext context, OrderModel o) async {
    final ok = await showReviewSheet(context, orderId: o.id);
    if (ok && context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t('thanks_review'))));
  }

  @override
  Widget build(BuildContext context) => PageBody(
        maxWidth: 700,
        child: StreamBuilder<List<OrderModel>>(
          stream: ClientApi().myOrders(),
          builder: (_, snap) {
            final list = snap.data;
            return ListView(padding: const EdgeInsets.all(16), children: [
              PageTitle(title: t('my_orders'), subtitle: t('my_orders_sub')),
              const SizedBox(height: 16),
              if (list == null)
                const Padding(padding: EdgeInsets.all(40), child: Center(child: CircularProgressIndicator()))
              else if (list.isEmpty)
                Padding(padding: const EdgeInsets.only(top: 40), child: EmptyState(icon: Icons.receipt_long_rounded, text: t('no_my_orders')))
              else
                for (final o in list)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _OrderCard(o, onCancel: () => _cancel(context, o), onReview: () => _review(context, o)),
                  ),
            ]);
          },
        ),
      );
}

class _OrderCard extends StatelessWidget {
  final OrderModel o;
  final VoidCallback onCancel, onReview;
  const _OrderCard(this.o, {required this.onCancel, required this.onReview});

  @override
  Widget build(BuildContext context) => SoftCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: Text(o.service, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: kInk))),
            StatusChip(o.status),
          ]),
          const SizedBox(height: 10),
          if (o.status != 'annulee') _Tracker(o.status),
          if (o.status != 'annulee') const SizedBox(height: 12),
          _line(Icons.event_rounded, '${t('scheduled_for')} ${fmtDate(o.scheduled ?? o.date)}'),
          _line(Icons.location_on_rounded, o.address),
          if (o.vehicle.isNotEmpty) _line(Icons.directions_car_rounded, o.vehicle),
          _line(payIcon(o.paymentMethod), '${payLabel(o.paymentMethod)}${o.paid ? ' · ${t('paid')} ✔' : ''}'),
          const Divider(height: 22),
          Row(children: [
            Text('${fmtDA(o.price)} ${t('da')}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: kBlue)),
            const Spacer(),
            if (o.canCancel) TextButton.icon(onPressed: onCancel, icon: const Icon(Icons.close_rounded, size: 18, color: kRed), label: Text(t('cancel_order'), style: const TextStyle(color: kRed))),
            if (o.canReview) FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: kYellow, foregroundColor: kNavy, minimumSize: const Size(0, 40)),
              onPressed: onReview,
              icon: const Icon(Icons.star_rounded, size: 18),
              label: Text(t('leave_review')),
            ),
          ]),
        ]),
      );

  Widget _line(IconData i, String s) => Padding(
        padding: const EdgeInsets.only(bottom: 5),
        child: Row(children: [
          Icon(i, size: 16, color: kMuted),
          const SizedBox(width: 8),
          Expanded(child: Text(s, style: const TextStyle(color: kMuted, fontSize: 13))),
        ]),
      );
}

/// Barre de progression : nouvelle → confirmée → en cours → terminée.
class _Tracker extends StatelessWidget {
  final String status;
  const _Tracker(this.status);

  @override
  Widget build(BuildContext context) {
    const steps = ['nouvelle', 'confirmee', 'en_cours', 'terminee'];
    final cur = steps.indexOf(status).clamp(0, 3);
    return Row(children: [
      for (var i = 0; i < steps.length; i++) ...[
        Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(shape: BoxShape.circle, color: i <= cur ? statusColor(steps[cur]) : kLine),
          child: Icon(i < cur ? Icons.check_rounded : statusIcon(steps[i]), size: 13, color: i <= cur ? Colors.white : kMuted),
        ),
        if (i < steps.length - 1) Expanded(child: Container(height: 3, color: i < cur ? statusColor(steps[cur]) : kLine)),
      ],
    ]);
  }
}
