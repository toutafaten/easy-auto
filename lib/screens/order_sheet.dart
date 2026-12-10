import 'package:flutter/material.dart';
import '../core/api_client.dart';
import '../core/constants.dart';
import '../core/l10n.dart';
import '../models/service_model.dart';
import '../services/client_api_service.dart';
import 'package:latlong2/latlong.dart';
import '../widgets/pill.dart';
import '../widgets/service_image.dart';
import 'location_page.dart';

/// Formulaire de commande. Retourne true si la commande a été envoyée.
Future<bool> showOrderSheet(BuildContext context, ServiceModel s) async {
  final ok = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
    builder: (_) => _OrderSheet(s),
  );
  return ok == true;
}

class _OrderSheet extends StatefulWidget {
  final ServiceModel s;
  const _OrderSheet(this.s);
  @override
  State<_OrderSheet> createState() => _OrderSheetState();
}

class _OrderSheetState extends State<_OrderSheet> {
  final address = TextEditingController(), vehicle = TextEditingController(), note = TextEditingController();
  DateTime? when;
  LatLng? spot;
  String pay = 'especes';
  bool loading = false;
  String? error;

  Future<void> pickDate() async {
    final now = DateTime.now();
    final d = await showDatePicker(context: context, initialDate: when ?? now, firstDate: now, lastDate: now.add(const Duration(days: 90)));
    if (d == null || !mounted) return;
    final tm = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(when ?? now.add(const Duration(hours: 1))));
    if (tm == null) return;
    setState(() => when = DateTime(d.year, d.month, d.day, tm.hour, tm.minute));
  }

  Future<void> pickOnMap() async {
    final r = await pickLocation(context, start: spot, address: address.text);
    if (r == null || !mounted) return;
    setState(() {
      spot = r.point;
      if (r.address.isNotEmpty) address.text = r.address;
    });
  }

  Future<void> submit() async {
    if (address.text.trim().isEmpty || when == null) return setState(() => error = t('order_need_fields'));
    setState(() { loading = true; error = null; });
    try {
      await ClientApi().createOrder(
        serviceId: widget.s.id,
        address: address.text.trim(),
        scheduledAt: when!,
        paymentMethod: pay,
        vehicle: vehicle.text.trim(),
        note: [
          note.text.trim(),
          if (spot != null) 'https://maps.google.com/?q=${spot!.latitude.toStringAsFixed(6)},${spot!.longitude.toStringAsFixed(6)}',
        ].where((e) => e.isNotEmpty).join('\n'),
      );
      if (mounted) Navigator.pop(context, true);
    } on ApiException catch (e) {
      setState(() { error = e.message; loading = false; });
    }
  }

  @override
  Widget build(BuildContext context) => SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(22, 22, 22, 16 + MediaQuery.of(context).viewInsets.bottom),
          child: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(t('new_order'), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: kInk)),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: kBlueSoft, borderRadius: BorderRadius.circular(18)),
                child: Row(children: [
                  AppImage(serviceAsset(widget.s), width: 64, height: 54, radius: 12),
                  const SizedBox(width: 12),
                  Expanded(child: Text(widget.s.name, style: const TextStyle(fontWeight: FontWeight.w800, color: kInk))),
                  Text('${fmtDA(widget.s.price)} ${t('da')}', style: const TextStyle(fontWeight: FontWeight.w800, color: kBlue)),
                ]),
              ),
              const SizedBox(height: 14),
              TextField(controller: address, decoration: InputDecoration(labelText: t('address'), prefixIcon: const Icon(Icons.location_on_rounded))),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: pickOnMap,
                child: spot != null
                    ? MapPreview(spot!)
                    : Container(
                        height: 70,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(color: kBlueSoft, borderRadius: BorderRadius.circular(16), border: Border.all(color: kLine)),
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          const Icon(Icons.map_rounded, color: kBlue),
                          const SizedBox(width: 8),
                          Text(t('pick_on_map'), style: const TextStyle(fontWeight: FontWeight.w700, color: kBlue)),
                        ]),
                      ),
              ),
              const SizedBox(height: 12),
              TextField(controller: vehicle, decoration: InputDecoration(labelText: t('vehicle'), prefixIcon: const Icon(Icons.directions_car_rounded))),
              const SizedBox(height: 12),
              InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: pickDate,
                child: InputDecorator(
                  decoration: InputDecoration(labelText: t('when'), prefixIcon: const Icon(Icons.event_rounded)),
                  child: Text(when == null ? t('pick_date') : fmtDate(when), style: TextStyle(color: when == null ? kMuted : kInk, fontWeight: FontWeight.w600)),
                ),
              ),
              const SizedBox(height: 12),
              TextField(controller: note, maxLines: 2, decoration: InputDecoration(labelText: t('note_opt'), prefixIcon: const Icon(Icons.notes_rounded))),
              const SizedBox(height: 14),
              Text(t('pay_method'), style: const TextStyle(color: kMuted, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Wrap(spacing: 8, runSpacing: 8, children: [
                for (final m in ['especes', 'carte', 'livraison']) Pill(label: payLabel(m), icon: payIcon(m), selected: pay == m, onTap: () => setState(() => pay = m)),
              ]),
              if (error != null) Padding(padding: const EdgeInsets.only(top: 12), child: Text(error!, style: const TextStyle(color: kRed))),
              const SizedBox(height: 18),
              FilledButton.icon(
                style: FilledButton.styleFrom(backgroundColor: kYellow, foregroundColor: kNavy, minimumSize: const Size.fromHeight(52)),
                onPressed: loading ? null : submit,
                icon: loading ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(strokeWidth: 2, color: kNavy)) : const Icon(Icons.check_rounded),
                label: Text(t('confirm_order'), style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
              ),
            ]),
          ),
        ),
      );
}
