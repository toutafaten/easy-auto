import 'package:flutter/material.dart';
import '../core/constants.dart';

class Panel extends StatelessWidget {
  final String title;
  final IconData? icon;
  final Widget? trailing;
  final Widget child;
  const Panel({super.key, required this.title, required this.child, this.icon, this.trailing});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: kLine),
          boxShadow: kSoftShadow,
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            if (icon != null) ...[
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: kBlueSoft, borderRadius: BorderRadius.circular(12)),
                child: Icon(icon, size: 18, color: kBlue),
              ),
              const SizedBox(width: 10),
            ],
            Expanded(child: Text(title, style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800, color: kInk))),
            if (trailing != null) trailing!,
          ]),
          const SizedBox(height: 16),
          child,
        ]),
      );
}
