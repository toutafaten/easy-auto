import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import '../core/constants.dart';
import '../core/l10n.dart';

class PickedLocation {
  final LatLng point;
  final String address;
  const PickedLocation(this.point, this.address);
}

const kDefaultCenter = LatLng(35.6971, -0.6308); // Oran

/// Carte OpenStreetMap (sans clé API) : touchez la carte pour placer le repère.
Future<PickedLocation?> pickLocation(BuildContext context, {LatLng? start, String address = ''}) =>
    Navigator.push<PickedLocation>(context, MaterialPageRoute(builder: (_) => LocationPage(start: start, address: address)));

class LocationPage extends StatefulWidget {
  final LatLng? start;
  final String address;
  const LocationPage({super.key, this.start, this.address = ''});
  @override
  State<LocationPage> createState() => _LocationPageState();
}

class _LocationPageState extends State<LocationPage> {
  final map = MapController();
  late LatLng point = widget.start ?? kDefaultCenter;
  late final addr = TextEditingController(text: widget.address);
  bool locating = false;

  @override
  void initState() {
    super.initState();
    if (widget.start == null) _locate();
  }

  Future<void> _locate() async {
    setState(() => locating = true);
    try {
      var p = await Geolocator.checkPermission();
      if (p == LocationPermission.denied) p = await Geolocator.requestPermission();
      if (p == LocationPermission.denied || p == LocationPermission.deniedForever) return;
      final pos = await Geolocator.getCurrentPosition();
      point = LatLng(pos.latitude, pos.longitude);
      map.move(point, 16);
    } catch (_) {
      // GPS indisponible : on garde la position par défaut
    } finally {
      if (mounted) setState(() => locating = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(t('your_location'), style: const TextStyle(fontWeight: FontWeight.w800))),
        body: Stack(children: [
          FlutterMap(
            mapController: map,
            options: MapOptions(initialCenter: point, initialZoom: 15, onTap: (_, p) => setState(() => point = p)),
            children: [
              TileLayer(urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', userAgentPackageName: 'com.easyauto.client'),
              MarkerLayer(markers: [
                Marker(point: point, width: 56, height: 56, alignment: Alignment.topCenter, child: const Icon(Icons.location_on_rounded, color: kRed, size: 52)),
              ]),
            ],
          ),
          Positioned(
            right: 16,
            bottom: 230,
            child: FloatingActionButton(
              heroTag: 'locate',
              onPressed: _locate,
              child: locating ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2, color: kNavy)) : const Icon(Icons.my_location_rounded),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: EdgeInsets.fromLTRB(20, 18, 20, 16 + MediaQuery.of(context).padding.bottom),
              decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(28)), boxShadow: kSoftShadow),
              child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  const Icon(Icons.location_on_rounded, color: kNavy),
                  const SizedBox(width: 8),
                  Text(t('your_location'), style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: kInk)),
                ]),
                const SizedBox(height: 10),
                TextField(controller: addr, decoration: InputDecoration(labelText: t('address'), prefixIcon: const Icon(Icons.edit_location_alt_rounded))),
                const SizedBox(height: 14),
                FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: kYellow, foregroundColor: kNavy, minimumSize: const Size.fromHeight(52)),
                  onPressed: () => Navigator.pop(context, PickedLocation(point, addr.text.trim())),
                  child: Text(t('confirm'), style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                ),
              ]),
            ),
          ),
        ]),
      );
}

/// Aperçu de carte non interactif (rendu « image » de la carte).
class MapPreview extends StatelessWidget {
  final LatLng point;
  final double height;
  const MapPreview(this.point, {super.key, this.height = 130});

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          height: height,
          child: IgnorePointer(
            child: FlutterMap(
              key: ValueKey(point),
              options: MapOptions(initialCenter: point, initialZoom: 15, interactionOptions: const InteractionOptions(flags: InteractiveFlag.none)),
              children: [
                TileLayer(urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', userAgentPackageName: 'com.easyauto.client'),
                MarkerLayer(markers: [Marker(point: point, width: 44, height: 44, alignment: Alignment.topCenter, child: const Icon(Icons.location_on_rounded, color: kRed, size: 42))]),
              ],
            ),
          ),
        ),
      );
}
