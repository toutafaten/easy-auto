import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../core/l10n.dart';
import '../services/client_api_service.dart';
import '../widgets/lang_menu.dart';
import '../widgets/logo.dart';
import 'chat_page.dart';
import 'my_orders_page.dart';
import 'profile_page.dart';
import 'reviews_page.dart';
import 'services_page.dart';

class ClientHome extends StatefulWidget {
  const ClientHome({super.key});
  @override
  State<ClientHome> createState() => _ClientHomeState();
}

class _ClientHomeState extends State<ClientHome> {
  int index = 0;

  @override
  void initState() {
    super.initState();
    Session.load().catchError((_) {});
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      ServicesPage(onOrdered: () => setState(() => index = 1)),
      const MyOrdersPage(),
      const ReviewsPage(),
      const ProfilePage(),
    ];
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 16,
        title: const EasyAutoLogo(size: 34, textColor: kNavy, autoColor: kBlue),
        actions: [const LangMenu(), const SizedBox(width: 12)],
      ),
      body: IndexedStack(index: index, children: pages),
      floatingActionButton: FloatingActionButton(
        heroTag: 'chatbot',
        backgroundColor: kYellow,
        foregroundColor: kNavy,
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatPage())),
        child: const Icon(Icons.smart_toy_rounded),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        destinations: [
          NavigationDestination(icon: const Icon(Icons.local_car_wash_outlined), selectedIcon: const Icon(Icons.local_car_wash_rounded), label: t('nav_services')),
          NavigationDestination(icon: const Icon(Icons.receipt_long_outlined), selectedIcon: const Icon(Icons.receipt_long_rounded), label: t('nav_my_orders')),
          NavigationDestination(icon: const Icon(Icons.star_outline_rounded), selectedIcon: const Icon(Icons.star_rounded), label: t('nav_reviews_u')),
          NavigationDestination(icon: const Icon(Icons.person_outline_rounded), selectedIcon: const Icon(Icons.person_rounded), label: t('nav_profile')),
        ],
      ),
    );
  }
}
