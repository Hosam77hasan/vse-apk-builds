import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'providers/catalog_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/order_provider.dart';
import 'views/screens/home_screen.dart';
import 'views/screens/cart_screen.dart';
import 'views/screens/orders_screen.dart';
import 'views/screens/profile_screen.dart';

void main() {
  runApp(const EsdMarketApp());
}

class EsdMarketApp extends StatelessWidget {
  const EsdMarketApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<CatalogProvider>(
          create: (_) => CatalogProvider()..load(),
        ),
        ChangeNotifierProvider<CartProvider>(
          create: (_) => CartProvider(),
        ),
        ChangeNotifierProvider<OrderProvider>(
          create: (_) => OrderProvider(),
        ),
      ],
      child: MaterialApp(
        title: 'ASD Market',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const MainShell(),
      ),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  static const List<String> _labels = <String>[
    'الرئيسية',
    'السلة',
    'طلباتي',
    'حسابي',
  ];

  static const List<IconData> _icons = <IconData>[
    Icons.home,
    Icons.shopping_cart,
    Icons.receipt_long,
    Icons.person,
  ];

  void _onDestinationSelected(int i) {
    setState(() {
      _index = i;
    });
  }

  Widget _buildBody() {
    switch (_index) {
      case 0:
        return const HomeScreen();
      case 1:
        return const CartScreen();
      case 2:
        return const OrdersScreen();
      case 3:
        return const ProfileScreen();
      default:
        return const HomeScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBody(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: _onDestinationSelected,
        items: List<BottomNavigationBarItem>.generate(
          _labels.length,
          (int i) => BottomNavigationBarItem(
            icon: Icon(_icons[i]),
            label: _labels[i],
          ),
        ),
      ),
    );
  }
}
