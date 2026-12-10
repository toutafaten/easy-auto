import 'package:flutter/material.dart';
import '../core/constants.dart';

/// Pastille sélectionnable (catégories, mode de paiement).
class Pill extends StatelessWidget {
  final String label;
  final IconData? icon;
  final bool selected;
  final VoidCallback onTap;
  const Pill({super.key, required this.label, required this.selected, required this.onTap, this.icon});

  @override
  Widget build(BuildContext context) => InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: selected ? kBlue : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: selected ? kBlue : kLine),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            if (icon != null) ...[Icon(icon, size: 17, color: selected ? Colors.white : kMuted), const SizedBox(width: 6)],
            Text(label, style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: selected ? Colors.white : kInk)),
          ]),
        ),
      );
}
