import '../models/category.dart';
import '../models/product.dart';

class CatalogService {
  Future<List<Category>> fetchCategories() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return const [
      Category(id: 'all', name: 'الكل', icon: 'grid'),
      Category(id: 'electronics', name: 'إلكترونيات', icon: 'devices'),
      Category(id: 'fashion', name: 'أزياء', icon: 'checkroom'),
      Category(id: 'home', name: 'المنزل', icon: 'chair'),
      Category(id: 'beauty', name: 'العناية', icon: 'spa'),
    ];
  }

  Future<List<Product>> fetchProducts() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return const [
      Product(
        id: 'p1',
        name: 'سماعات لاسلكية احترافية',
        description:
            'سماعات بلوتوث 5.3 بعزل ضوضاء نشط، بطارية تدوم 30 ساعة، وشحن سريع عبر USB-C. مثالية للعمل والسفر.',
        price: 899.0,
        categoryId: 'electronics',
        imageUrl:
            'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600',
        rating: 4.7,
        stock: 12,
      ),
      Product(
        id: 'p2',
        name: 'ساعة ذكية رياضية',
        description:
            'ساعة ذكية بشاشة AMOLED، مقاومة للماء، تتبع النشاط ونبضات القلب، وبطارية تدوم أسبوعاً كاملاً.',
        price: 1250.0,
        categoryId: 'electronics',
        imageUrl:
            'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600',
        rating: 4.5,
        stock: 8,
      ),
      Product(
        id: 'p3',
        name: 'حقيبة ظهر جلدية',
        description:
            'حقيبة ظهر أنيقة من الجلد الطبيعي، جيب مبطّن للابتوب حتى 15 بوصة، وتصميم عملي للاستخدام اليومي.',
        price: 650.0,
        categoryId: 'fashion',
        imageUrl:
            'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=600',
        rating: 4.3,
        stock: 15,
      ),
      Product(
        id: 'p4',
        name: 'نظارة شمسية كلاسيكية',
        description:
            'نظارة شمسية بإطار معدني خفيف وعدسات مستقطبة بحماية UV400، تناسب جميع الإطلالات.',
        price: 420.0,
        categoryId: 'fashion',
        imageUrl:
            'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=600',
        rating: 4.4,
        stock: 20,
      ),
      Product(
        id: 'p5',
        name: 'مصباح مكتبي LED',
        description:
            'مصباح مكتبي بإضاءة LED قابلة للتعديل بثلاث درجات، ذراع مرن، ومنفذ شحن USB مدمج.',
        price: 320.0,
        categoryId: 'home',
        imageUrl:
            'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?w=600',
        rating: 4.6,
        stock: 18,
      ),
      Product(
        id: 'p6',
        name: 'طقم أكواب سيراميك',
        description:
            'طقم من 6 أكواب سيراميك بتصميم عصري، آمن للاستخدام في الميكروويف وغسالة الأطباق.',
        price: 280.0,
        categoryId: 'home',
        imageUrl:
            'https://images.unsplash.com/photo-1514228742587-6b1558fcca3d?w=600',
        rating: 4.2,
        stock: 25,
      ),
      Product(
        id: 'p7',
        name: 'عطر شرقي فاخر',
        description:
            'عطر شرقي بتركيبة من العود والعنبر والمسك، ثبات يدوم طويلاً، حجم 100 مل.',
        price: 780.0,
        categoryId: 'beauty',
        imageUrl:
            'https://images.unsplash.com/photo-1541643600914-78b084683601?w=600',
        rating: 4.8,
        stock: 10,
      ),
      Product(
        id: 'p8',
        name: 'مجموعة عناية بالبشرة',
        description:
            'مجموعة متكاملة للعناية بالبشرة تشمل غسول، تونر، ومرطب بمواد طبيعية لطيفة على البشرة.',
        price: 540.0,
        categoryId: 'beauty',
        imageUrl:
            'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=600',
        rating: 4.5,
        stock: 14,
      ),
    ];
  }
}
