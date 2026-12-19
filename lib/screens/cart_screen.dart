import 'package:flutter/material.dart';
import 'orders_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key, this.onDestinationSelected});

  final void Function(int index)? onDestinationSelected;

  static const List<Map<String, String>> _items = <Map<String, String>>[
    <String, String>{
      'title': 'سماعات لاسلكية',
      'subtitle': '249 ر.س × 1',
      'icon': 'headphones',
      'trailing': '249 ر.س',
    },
    <String, String>{
      'title': 'ساعة ذكية',
      'subtitle': '599 ر.س × 1',
      'icon': 'watch',
      'trailing': '599 ر.س',
    },
    <String, String>{
      'title': 'حقيبة ظهر',
      'subtitle': '129 ر.س × 1',
      'icon': 'backpack',
      'trailing': '129 ر.س',
    },
  ];

  static const Map<String, IconData> _iconMap = <String, IconData>{
    'headphones': Icons.headphones,
    'watch': Icons.watch,
    'backpack': Icons.backpack,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('سلة المشتريات')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.all(16),
              child: TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0, end: 1),
                duration: const Duration(milliseconds: 500),
                builder: (BuildContext context, double value, Widget? child) {
                  return Opacity(
                    opacity: value,
                    child: Transform.translate(
                      offset: Offset(0, 24 * (1 - value)),
                      child: child,
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: <Color>[
                        const Color(0xFF7C4DFF).withValues(alpha: 0.9),
                        const Color(0xFF00E5FF).withValues(alpha: 0.9),
                      ],
                    ),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'ASD Market',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'راجع منتجاتك قبل إتمام الطلب',
                        style: TextStyle(fontSize: 14, color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _items.length,
                separatorBuilder: (BuildContext context, int index) =>
                    const Divider(color: Color(0xFF2A2A2A)),
                itemBuilder: (BuildContext context, int index) {
                  final Map<String, String> item = _items[index];
                  return ListTile(
                    leading: Icon(
                      _iconMap[item['icon']] ?? Icons.shopping_bag,
                      color: const Color(0xFFCCFF00),
                    ),
                    title: Text(
                      item['title']!,
                      style: const TextStyle(color: Colors.white),
                    ),
                    subtitle: Text(
                      item['subtitle']!,
                      style: const TextStyle(color: Color(0xFFB0B0B0)),
                    ),
                    trailing: Text(
                      item['trailing']!,
                      style: const TextStyle(
                        color: Color(0xFFCCFF00),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: <Color>[Color(0xFF1E1E1E), Color(0xFF2A2A2A)],
                    ),
                  ),
                  child: Column(
                    children: <Widget>[
                      Row(
                        children: const <Widget>[
                          Text(
                            'المجموع الفرعي',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFFB0B0B0),
                            ),
                          ),
                          Spacer(),
                          Text(
                            '977 ر.س',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: const <Widget>[
                          Text(
                            'الشحن',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFFB0B0B0),
                            ),
                          ),
                          Spacer(),
                          Text(
                            '25 ر.س',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Divider(color: Color(0xFF2A2A2A)),
                      const SizedBox(height: 8),
                      Row(
                        children: const <Widget>[
                          Text(
                            'الإجمالي',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Spacer(),
                          Text(
                            '1002 ر.س',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFCCFF00),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: FilledButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (BuildContext context) => const OrdersScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.check_circle),
                label: const Text('إتمام الطلب'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
