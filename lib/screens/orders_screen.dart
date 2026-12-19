import 'package:flutter/material.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key, this.onDestinationSelected});

  final void Function(int index)? onDestinationSelected;

  static const List<Map<String, String>> _orders = <Map<String, String>>[
    <String, String>{
      'title': 'ORD-1001',
      'subtitle': 'سماعات لاسلكية × 1',
      'trailing': '249 ر.س',
    },
    <String, String>{
      'title': 'ORD-1002',
      'subtitle': 'ساعة ذكية × 1',
      'trailing': '599 ر.س',
    },
    <String, String>{
      'title': 'ORD-1003',
      'subtitle': 'حقيبة ظهر × 1',
      'trailing': '129 ر.س',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('طلباتي')),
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
                        'تابع حالة طلباتك',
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
                itemCount: _orders.length,
                separatorBuilder: (BuildContext context, int index) =>
                    const Divider(color: Color(0xFF2A2A2A)),
                itemBuilder: (BuildContext context, int index) {
                  final Map<String, String> item = _orders[index];
                  return ListTile(
                    leading: const Icon(
                      Icons.receipt_long,
                      color: Color(0xFFCCFF00),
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
              child: FilledButton.icon(
                onPressed: () {
                  if (onDestinationSelected != null) {
                    onDestinationSelected!(0);
                  } else {
                    Navigator.of(context).popUntil(
                      (Route<dynamic> route) => route.isFirst,
                    );
                  }
                },
                icon: const Icon(Icons.home),
                label: const Text('العودة للرئيسية'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
