import 'package:flutter/material.dart';
import '../core/api_client.dart';
import 'client_home.dart';
import 'login_page.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<bool>(
        valueListenable: ApiClient.loggedIn,
        builder: (_, logged, __) => logged ? const ClientHome() : const LoginPage(),
      );
}
