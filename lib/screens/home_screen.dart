import 'package:flutter/material.dart';
import 'product_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.onDestinationSelected});

  final void Function(int index)? onDestinationSelected;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  static const List<Map<String, String>> _products = <Map<String, String>>[
    <String, String>{
      'title': 'سماعات لاسلكية',
      'subtitle': '249 ر.س',
      'icon': 'headphones',
    },
    <String, String>{
      'title': 'ساعة ذكية',
      'subtitle': '599 ر.س',
      'icon': 'watch',
    },
    <String, String>{
      'title': 'حقيبة ظهر',
      'subtitle': '129 ر.س',
      'icon': 'backpack',
    },
    <String, String>{
      'title': 'مصباح مكتبي',
      'subtitle': '89 ر.س',
      'icon': 'light',
    },
    <String, String>{
      'title': 'قميص قطني',
      'subtitle': '79 ر.س',
      'icon': 'checkroom',
    },
    <String, String>{
      'title': 'كرسي مكتب',
      'subtitle': '450 ر.س',
      'icon': 'chair',
    },
  ];

  static const Map<String, IconData> _iconMap = <String, IconData>{
    'headphones': Icons.headphones,
    'watch': Icons.watch,
    'backpack': Icons.backpack,
    'light': Icons.light,
    'checkroom': Icons.checkroom,
    'chair': Icons.chair,
  };

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, String>> get _filtered {
    if (_query.trim().isEmpty) return _products;
    final String q = _query.trim();
    return _products
        .where((Map<String, String> p) =>
            p['title']!.contains(q) || p['subtitle']!.contains(q))
        .toList();
  }

  void _openProduct() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => const ProductDetailScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ASD Market')),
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const Text(
                        'ASD Market',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'تسوّق أفضل المنتجات بأسعار منافسة',
                        style: TextStyle(fontSize: 14, color: Colors.white),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: <Widget>[
                          _PulsingChip(label: 'عروض اليوم'),
                          const SizedBox(width: 8),
                          const Chip(label: Text('شحن سريع')),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: _searchController,
                onChanged: (String value) {
                  setState(() {
                    _query = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'ابحث عن منتج...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: const Color(0xFF1E1E1E),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: const <Widget>[
                  Chip(
                    avatar: Icon(Icons.grid_view, size: 18),
                    label: Text('الكل'),
                  ),
                  SizedBox(width: 8),
                  Chip(
                    avatar: Icon(Icons.devices, size: 18),
                    label: Text('أجهزة'),
                  ),
                  SizedBox(width: 8),
                  Chip(
                    avatar: Icon(Icons.checkroom, size: 18),
                    label: Text('ملابس'),
                  ),
                  SizedBox(width: 8),
                  Chip(
                    avatar: Icon(Icons.chair, size: 18),
                    label: Text('أثاث'),
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'المنتجات المميزة',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _filtered.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  mainAxisExtent: 220,
                ),
                itemBuilder: (BuildContext context, int index) {
                  final Map<String, String> item = _filtered[index];
                  return Card(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: _openProduct,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            Icon(
                              _iconMap[item['icon']] ?? Icons.shopping_bag,
                              size: 36,
                              color: const Color(0xFFCCFF00),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              item['title']!,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item['subtitle']!,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Color(0xFFCCFF00),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PulsingChip extends StatefulWidget {
  const _PulsingChip({required this.label});

  final String label;

  @override
  State<_PulsingChip> createState() => _PulsingChipState();
}

class _PulsingChipState extends State<_PulsingChip>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: Tween<double>(begin: 0.6, end: 1).animate(_controller),
      child: ScaleTransition(
        scale: Tween<double>(begin: 0.96, end: 1.04).animate(_controller),
        child: Chip(label: Text(widget.label)),
      ),
    );
  }
}
