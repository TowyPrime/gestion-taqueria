import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gestion_taqueria_lety/screens/order_screen.dart';
import 'package:gestion_taqueria_lety/utils/constants.dart';
import 'package:gestion_taqueria_lety/utils/auth_helper.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isTablet = false;
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_isInitialized) {
      _isInitialized = true;
      final shortestSide = MediaQuery.sizeOf(context).shortestSide;
      _isTablet = shortestSide >= ladoCortoMinimo;

      if (_isTablet) {
        SystemChrome.setPreferredOrientations([
          DeviceOrientation.landscapeLeft,
          DeviceOrientation.landscapeRight,
        ]);
      }
    }
  }

  @override
  void dispose() {
    if (_isTablet) {
      SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Gestión de taquería Lety'),
        actions: [
          IconButton(
            onPressed: () async {
              await cerrarSesion(context);
            },
            icon: Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: const OrderScreen(),
    );
  }
}
