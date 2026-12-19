import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, this.onDestinationSelected});

  final void Function(int index)? onDestinationSelected;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notifications = false;

  static const List<Map<String, String>> _info = <Map<String, String>>[
    <String, String>{
      'title': 'الاسم',
      'subtitle': 'أحمد محمد',
      'icon': 'person',
      'trailing': 'تعديل',
    },
    <String, String>{
      'title': 'رقم الجوال',
      'subtitle': '05xxxxxxxx',
      'icon': 'phone',
      'trailing': 'تعديل',
    },
    <String, String>{
      'title': 'العنوان',
      'subtitle': 'الرياض، السعودية',
      'icon': 'location_on',
      'trailing': 'تعديل',
    },
  ];

  static const Map<String, IconData> _iconMap = <String, IconData>{
    'person': Icons.person,
    'phone': Icons.phone,
    'location_on': Icons.location_on,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('حسابي')),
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
                        'إدارة بياناتك وإعدادات حسابك',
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
                itemCount: _info.length,
                separatorBuilder: (BuildContext context, int index) =>
                    const Divider(color: Color(0xFF2A2A2A)),
                itemBuilder: (BuildContext context, int index) {
                  final Map<String, String> item = _info[index];
                  return ListTile(
                    leading: Icon(
                      _iconMap[item['icon']] ?? Icons.person,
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
                child: SwitchListTile(
                  title: const Text(
                    'الإشعارات',
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: const Text(
                    'استلام تنبيهات العروض والطلبات',
                    style: TextStyle(color: Color(0xFFB0B0B0)),
                  ),
                  value: _notifications,
                  activeColor: const Color(0xFFCCFF00),
                  onChanged: (bool value) {
                    setState(() {
                      _notifications = value;
                    });
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: FilledButton.icon(
                onPressed: () {
                  if (widget.onDestinationSelected != null) {
                    widget.onDestinationSelected!(0);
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
