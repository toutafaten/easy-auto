import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../core/l10n.dart';
import '../models/service_model.dart';
import '../services/client_api_service.dart';
import '../widgets/common.dart';
import '../widgets/service_image.dart';
import 'order_sheet.dart';

class ServicesPage extends StatefulWidget {
  final VoidCallback onOrdered;
  const ServicesPage({super.key, required this.onOrdered});
  @override
  State<ServicesPage> createState() => _ServicesPageState();
}

class _ServicesPageState extends State<ServicesPage> {
  late Future<List<ServiceModel>> future = ClientApi().services();
  String cat = 'all';

  Future<void> _refresh() async {
    setState(() => future = ClientApi().services());
    await future.catchError((_) => <ServiceModel>[]);
  }

  Future<void> _order(ServiceModel s) async {
    final ok = await showOrderSheet(context, s);
    if (ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t('order_sent'))));
      widget.onOrdered();
    }
  }

  @override
  Widget build(BuildContext context) => PageBody(
        maxWidth: 700,
        child: RefreshIndicator(
          onRefresh: _refresh,
          child: FutureBuilder<List<ServiceModel>>(
            future: future,
            builder: (_, snap) {
              final all = snap.data ?? [];
              final list = cat == 'all' ? all : all.where((s) => s.category == cat).toList();
              final washes = all.where((s) => s.category == 'lavage').toList();
              return ListView(padding: const EdgeInsets.all(16), children: [
                ValueListenableBuilder(
                  valueListenable: Session.user,
                  builder: (_, u, __) => PageTitle(
                    title: t('hello_user', {'name': (u?.name ?? '').split(' ').first}).replaceAll('  ', ' '),
                    subtitle: t('home_sub'),
                  ),
                ),
                const SizedBox(height: 16),
                _HeroBanner(
                  price: washes.isEmpty ? null : washes.map((s) => s.price).reduce((a, b) => a < b ? a : b),
                  onTap: () => setState(() => cat = 'lavage'),
                ),
                const SizedBox(height: 18),
                Text(t('our_services'), style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: kInk)),
                const SizedBox(height: 10),
                Row(children: [
                  _CatTile(icon: Icons.apps_rounded, label: t('all'), color: kBlue, selected: cat == 'all', onTap: () => setState(() => cat = 'all')),
                  const SizedBox(width: 10),
                  _CatTile(icon: Icons.local_car_wash_rounded, label: t('cat_wash'), color: kTeal, selected: cat == 'lavage', onTap: () => setState(() => cat = 'lavage')),
                  const SizedBox(width: 10),
                  _CatTile(icon: Icons.build_rounded, label: t('cat_maint'), color: kOrange, selected: cat == 'entretien', onTap: () => setState(() => cat = 'entretien')),
                ]),
                const SizedBox(height: 18),
                if (snap.connectionState != ConnectionState.done)
                  const Padding(padding: EdgeInsets.all(40), child: Center(child: CircularProgressIndicator()))
                else if (snap.hasError)
                  Padding(padding: const EdgeInsets.only(top: 40), child: EmptyState(icon: Icons.wifi_off_rounded, text: '${snap.error}'))
                else if (list.isEmpty)
                  Padding(padding: const EdgeInsets.only(top: 40), child: EmptyState(icon: Icons.local_car_wash_rounded, text: t('no_services_u')))
                else
                  for (final s in list) Padding(padding: const EdgeInsets.only(bottom: 12), child: _ServiceCard(s, onOrder: () => _order(s))),
              ]);
            },
          ),
        ),
      );
}

/// Grande bannière avec photo (assets/images/hero.jpg) et bouton flèche jaune.
class _HeroBanner extends StatelessWidget {
  final num? price;
  final VoidCallback onTap;
  const _HeroBanner({required this.price, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          height: 170,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), boxShadow: kSoftShadow),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Stack(fit: StackFit.expand, children: [
              const AppImage('assets/images/hero.jpg', radius: 0),
              const DecoratedBox(
                decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.bottomCenter, end: Alignment.topCenter, colors: [Color(0xE6071B33), Color(0x00071B33)])),
              ),
              Padding(
                padding: const EdgeInsets.all(18),
                child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                  Expanded(
                    child: Column(mainAxisAlignment: MainAxisAlignment.end, crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(t('cat_wash'), style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                      if (price != null) Text('${t('from_price')} ${fmtDA(price!)} ${t('da')}', style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w600)),
                    ]),
                  ),
                  Container(
                    width: 42,
                    height: 42,
                    decoration: const BoxDecoration(color: kYellow, shape: BoxShape.circle),
                    child: Icon(L10n.rtl ? Icons.arrow_back_rounded : Icons.arrow_forward_rounded, color: kNavy),
                  ),
                ]),
              ),
            ]),
          ),
        ),
      );
}

/// Tuile d'icône (catégorie) comme sur la maquette.
class _CatTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final bool selected;
  final VoidCallback onTap;
  const _CatTile({required this.icon, required this.label, required this.color, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) => Expanded(
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              color: selected ? kYellowSoft : Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: selected ? kYellow : kLine, width: selected ? 1.6 : 1),
              boxShadow: kSoftShadow,
            ),
            child: Column(children: [
              IconTile(icon, color: color, size: 44),
              const SizedBox(height: 8),
              Text(label, textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5, color: kInk)),
            ]),
          ),
        ),
      );
}

/// Carte service : photo à gauche, nom + prix + chevron (style maquette).
class _ServiceCard extends StatelessWidget {
  final ServiceModel s;
  final VoidCallback onOrder;
  const _ServiceCard(this.s, {required this.onOrder});

  @override
  Widget build(BuildContext context) {
    final wash = s.category == 'lavage';
    return SoftCard(
      onTap: onOrder,
      padding: const EdgeInsets.all(10),
      child: Row(children: [
        AppImage(serviceAsset(s), width: 92, height: 76, radius: 14, fallbackIcon: wash ? Icons.local_car_wash_rounded : Icons.build_rounded),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(s.name, style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800, color: kInk)),
            const SizedBox(height: 3),
            Row(children: [
              Icon(wash ? Icons.local_car_wash_rounded : Icons.build_rounded, size: 14, color: kMuted),
              const SizedBox(width: 4),
              Text(wash ? t('cat_wash') : t('cat_maint'), style: const TextStyle(color: kMuted, fontSize: 12.5)),
            ]),
            const SizedBox(height: 6),
            Text('${t('from_price')} ${fmtDA(s.price)} ${t('da')}', style: const TextStyle(fontWeight: FontWeight.w800, color: kBlue, fontSize: 14)),
          ]),
        ),
        Container(
          width: 36,
          height: 36,
          decoration: const BoxDecoration(color: kYellow, shape: BoxShape.circle),
          child: Icon(L10n.rtl ? Icons.chevron_left_rounded : Icons.chevron_right_rounded, color: kNavy),
        ),
      ]),
    );
  }
}
